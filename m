From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/wireless: reimplement secrets using ext_password_backend
Date: Mon, 25 Sep 2023 02:10:37 +0000
Message-ID: <180872.c1732797228@nixpkgs.nixlore.dev>
In-Reply-To: <180872@nixpkgs.nixlore.dev>
References: <180872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180872#issuecomment-1732797228
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think it works with the `sae_password` option; you need to use the `psk` option even with WPA3.
