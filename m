From: "MinerSebas" <MinerSebas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] stdenv: single make jobserver across multiple nix builds
Date: Sun, 19 May 2024 22:46:51 +0000
Message-ID: <143820.rc1606117154@nixpkgs.nixlore.dev>
In-Reply-To: <143820@nixpkgs.nixlore.dev>
References: <143820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143820#discussion_r1606117154
X-GitHub-Login: MinerSebas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/linux/default.nix b/pkgs/stdenv/linux/default.nix
> @@ -631,6 +631,18 @@ in
>        extraAttrs = {
>          inherit bootstrapTools;
>          shellPackage = prevStage.bash;
> +
> +        jscall = derivation {

Does this need to be abbreviated?
Initially i read the js as javascript, which made no sense.
Only in the context of this PR would i recognize this as standing for jobserver.
For this reason i would recommend against the js abbreviation.
