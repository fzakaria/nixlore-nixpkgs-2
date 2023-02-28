From: "MangoIV" <MangoIV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bkt: init at version 0.6.1
Date: Tue, 28 Feb 2023 13:21:12 +0000
Message-ID: <218803.rc1120056335@nixpkgs.nixlore.dev>
In-Reply-To: <218803.patch.f5c317d5ac5e@nixpkgs.nixlore.dev>
References: <218803@nixpkgs.nixlore.dev> <218803.patch.f5c317d5ac5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218803#discussion_r1120056335
X-GitHub-Login: MangoIV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/bkt/default.nix b/pkgs/tools/misc/bkt/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  pname = "bkt";
> +  version = "0.5.4";
> +
> +  src = fetchFromGitHub {
> +    owner = "dimo414";
> +    repo = pname;
> +    rev = "4b2e3b47e9ca4fdcdc82a01e5ec733a389f81e13";

inb4: this is necessary because the version change in the `Cargo.lock` is not included in the release for `0.5.4`, the diff between this commit and `0.5.4` is exactly that update. See https://github.com/dimo414/bkt/commit/4b2e3b47e9ca4fdcdc82a01e5ec733a389f81e13.
