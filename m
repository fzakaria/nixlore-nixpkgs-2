From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buzztrax: init at unstable-2022-01-26
Date: Mon, 22 May 2023 07:45:56 +0000
Message-ID: <233364.rc1200094603@nixpkgs.nixlore.dev>
In-Reply-To: <233364.patch.1aded019cb53@nixpkgs.nixlore.dev>
References: <233364@nixpkgs.nixlore.dev> <233364.patch.1aded019cb53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233364#discussion_r1200094603
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/buzztrax/default.nix b/pkgs/applications/audio/buzztrax/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +
> +  name = "buzztrax-git";
> +
> +  src = fetchFromGitHub {
> +    owner = "Buzztrax";
> +    repo = "buzztrax";
> +    rev = "833287c6a06bddc922cd346d6f0fcec7a882aee5";
> +    sha256 = "sha256-iI6m+zBWDDBjmeuU9Nm4aIbEKfaPe36APPktdjznQpU=";

```suggestion
    hash = "sha256-iI6m+zBWDDBjmeuU9Nm4aIbEKfaPe36APPktdjznQpU=";
```
