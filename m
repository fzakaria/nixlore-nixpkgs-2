From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] actiona: init at 3.10.2
Date: Sat, 23 Sep 2023 18:45:51 +0000
Message-ID: <256946.rc1335053893@nixpkgs.nixlore.dev>
In-Reply-To: <256946.patch.c669611bf24d@nixpkgs.nixlore.dev>
References: <256946@nixpkgs.nixlore.dev> <256946.patch.c669611bf24d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256946#discussion_r1335053893
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/actiona/default.nix b/pkgs/applications/misc/actiona/default.nix
> @@ -0,0 +1,86 @@
> [...]
> +
> +, textToSpeechSupport ? false
> +, qtspeech
> +}:
> +
> +stdenv.mkDerivation {
> +  pname = "actiona";
> +  version = "3.10.1-unstable-2022-05-28";

```suggestion
  version = "unstable-2022-05-28";
```
See https://nixos.org/manual/nixpkgs/stable/#sec-package-naming
