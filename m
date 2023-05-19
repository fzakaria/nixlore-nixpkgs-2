From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fiano: init at 1.2.0
Date: Fri, 19 May 2023 04:54:09 +0000
Message-ID: <232715.rc1198542518@nixpkgs.nixlore.dev>
In-Reply-To: <232715.patch.e8d796f8abcb@nixpkgs.nixlore.dev>
References: <232715@nixpkgs.nixlore.dev> <232715.patch.e8d796f8abcb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232715#discussion_r1198542518
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/fiano/default.nix b/pkgs/tools/misc/fiano/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  version = "1.2.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "linuxboot";
> +    repo = "fiano";
> +    rev = "v${version}";
> +    sha256 = "sha256-QX0XMec99YbYWyfRThhwDaNjKstkUEz6wsisBynprmg=";

```suggestion
    hash = "sha256-QX0XMec99YbYWyfRThhwDaNjKstkUEz6wsisBynprmg=";
```
