From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] BQN updates
Date: Sun, 03 Oct 2021 07:33:31 +0000
Message-ID: <140319.rc720785049@nixpkgs.nixlore.dev>
In-Reply-To: <140319.rc720737509@nixpkgs.nixlore.dev>
References: <140319@nixpkgs.nixlore.dev> <140319.rc720737509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140319#discussion_r720785049
X-GitHub-Login: AndersonTorres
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

`native-image` is not shown in PATH if it is not added to this list.
