From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/geoclue2: wait for network to be up when wifi provider is enabled
Date: Wed, 10 Aug 2022 04:00:24 +0000
Message-ID: <185301.c1210130383@nixpkgs.nixlore.dev>
In-Reply-To: <185301@nixpkgs.nixlore.dev>
References: <185301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185301#issuecomment-1210130383
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The wifi provider can't work without it after all.

If network *isn't* available, it doesn't blow up, right? Like, should this be required, or does after suffice? I think after is probably fine, but you know more about the software than me, so just making sure.
