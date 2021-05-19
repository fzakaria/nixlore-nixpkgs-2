From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reproxy: attempt to fix failing tests
Date: Wed, 19 May 2021 18:57:42 +0000
Message-ID: <123579.rc635506810@nixpkgs.nixlore.dev>
In-Reply-To: <123579.rc634717062@nixpkgs.nixlore.dev>
References: <123579@nixpkgs.nixlore.dev> <123579.rc634717062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123579#discussion_r635506810
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/reproxy/default.nix b/pkgs/servers/reproxy/default.nix
> @@ -11,6 +11,14 @@ buildGoModule rec {
>      hash = "sha256-RB3+IU6halnk/2REh2CLDpQN7djn4Y1QuL8y8xppnQw=";
>    };
>  
> +  patches = [
> +    # Larger timeouts for tests that were failing on Hydra.

Upstream made a 0.6.0 with the patch, so I went for that. 🙂
