From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vaultwarden: 1.28.0 -> 1.28.1
Date: Mon, 10 Apr 2023 18:10:24 +0000
Message-ID: <225506.r1377916400@nixpkgs.nixlore.dev>
In-Reply-To: <225506@nixpkgs.nixlore.dev>
References: <225506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225506#pullrequestreview-1377916400
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

https://github.com/NixOS/nixpkgs/blob/f672b32b2eeb2db0a0742884593d7f63ad75e9d1/pkgs/tools/security/vaultwarden/default.nix#L31-L33

can be removed now, if you want to do that :)

The referenced https://github.com/dani-garcia/vaultwarden/issues/712 has been closed (for quite a while actually, so this isn't specific to v1.28.1) 

Builds and tests successfully on `x86_64-linux` with `RUSTC_BOOTSTRAP = 1` removed fyi

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
