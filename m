From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixUnstable: 2.4pre20210601_5985b8b -> 2.4pre20210707_02dd6bb
Date: Wed, 07 Jul 2021 22:39:45 +0000
Message-ID: <129574.c875980795@nixpkgs.nixlore.dev>
In-Reply-To: <129574@nixpkgs.nixlore.dev>
References: <129574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129574#issuecomment-875980795
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please wait with merging. On this version of Nix I'm currently dealing with some weird messages like `error: ca hash mismatch importing path '/nix/store/hvwszfxaaj4r07yki6plhyfvccs5khpf-childprocess-4.1.0.gem';` for derivations that build perfectly fine with Nix 2.3 (on the client & daemon side).

Investigation will (hopefully) follow tomorrow.
