From: "m-bdf" <m-bdf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/geoclue2: wait for network to be up when wifi provider is enabled
Date: Sat, 08 Jul 2023 05:53:39 +0000
Message-ID: <185301.c1626877323@nixpkgs.nixlore.dev>
In-Reply-To: <185301@nixpkgs.nixlore.dev>
References: <185301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185301#issuecomment-1626877323
X-GitHub-Login: m-bdf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`network-online.target` doesn't exist in systemd user instances, so this does nothing.
There actually seems to be no way to ensure network is up before starting a user unit :confused:
