From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sourcery: init at 1.15.0
Date: Tue, 16 Apr 2024 18:13:14 +0000
Message-ID: <244908.rc1567770381@nixpkgs.nixlore.dev>
In-Reply-To: <244908.patch.772fc787d154@nixpkgs.nixlore.dev>
References: <244908@nixpkgs.nixlore.dev> <244908.patch.772fc787d154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244908#discussion_r1567770381
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -3217,6 +3218,32 @@ let
> [...]
> +        '';
> +
> +        nativeBuildInputs = lib.optionals stdenv.isLinux [ autoPatchelfHook ];
> +        buildInputs = [
> +          stdenv.cc.cc.lib
> +          libxcrypt-legacy
> +        ];
> +        meta = {

changelog, downloadPage, homepage is missing?
