From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] BQN updates
Date: Sat, 02 Oct 2021 22:38:12 +0000
Message-ID: <140319.rc720737509@nixpkgs.nixlore.dev>
In-Reply-To: <140319.patch.fc88ec5d9d0a@nixpkgs.nixlore.dev>
References: <140319@nixpkgs.nixlore.dev> <140319.patch.fc88ec5d9d0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140319#discussion_r720737509
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/bqn/dzaima-bqn/default.nix b/pkgs/development/interpreters/bqn/dzaima-bqn/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +    owner = "dzaima";
> +    repo = "BQN";
> +    rev = "d6bd66d26a89b8e9f956ec4f6b6bc5dcb5861a09";
> +    hash = "sha256-BLRep7OGHfDFowIAsBS19PTzgIhrdKMnO2JSjKuwGYo=";
> +  };
> +
> +  nativeBuildInputs = [
> +    jdk

If it is used in makeWrapper it does not need to be added here and if used at runtime it should be buildInputs.
