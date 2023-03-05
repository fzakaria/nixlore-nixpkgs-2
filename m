From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fragments: 2.0.2 -> 2.1, mark as broken
Date: Sun, 05 Mar 2023 12:23:43 +0000
Message-ID: <218310.rc1125656251@nixpkgs.nixlore.dev>
In-Reply-To: <218310.patch.322ea3b3f348@nixpkgs.nixlore.dev>
References: <218310@nixpkgs.nixlore.dev> <218310.patch.322ea3b3f348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218310#discussion_r1125656251
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/fragments/default.nix b/pkgs/applications/networking/p2p/fragments/default.nix
> @@ -31,14 +31,14 @@ let
> [...]
>      owner = "World";
>      repo = "Fragments";
>      rev = version;
> -    sha256 = "sha256-CMa1yka0kOxMhxSuazlJxTk4fzxuuwKYLBpEMwHbBUE=";
> +    sha256 = "sha256-/KtUcj41s9WeHzIgGWhYQv6oD/Df7WOnJAPuS6yGLHk=";
>    };
>  
>    postPatch = ''

No longer used, same for `python3`.
