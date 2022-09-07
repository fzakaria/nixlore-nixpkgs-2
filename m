From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freshrss: init at 1.20.0, tests and module
Date: Wed, 07 Sep 2022 21:26:25 +0000
Message-ID: <190172.rc965313932@nixpkgs.nixlore.dev>
In-Reply-To: <190172.r1099824292@nixpkgs.nixlore.dev>
References: <190172@nixpkgs.nixlore.dev> <190172.r1099824292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190172#discussion_r965313932
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/freshrss/default.nix b/pkgs/servers/freshrss/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  pname = "FreshRSS";
> +  version = "1.19.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "FreshRSS";
> +    repo = "FreshRSS";
> +    rev = version;
> +    sha256 = "sha256-UUDMYgYPvIuL5Jw2fFhJGoJ4KLNUBpk2pPc2UNa+ZSE=";

```suggestion
    hash = "sha256-UUDMYgYPvIuL5Jw2fFhJGoJ4KLNUBpk2pPc2UNa+ZSE=";
```
