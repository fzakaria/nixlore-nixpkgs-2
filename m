From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tt-rss-plugin-feediron: init at 1.32
Date: Sun, 24 Oct 2021 13:51:12 +0000
Message-ID: <142277.rc735122186@nixpkgs.nixlore.dev>
In-Reply-To: <142277.patch.49189584e78a@nixpkgs.nixlore.dev>
References: <142277@nixpkgs.nixlore.dev> <142277.patch.49189584e78a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142277#discussion_r735122186
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/tt-rss/plugin-feediron/default.nix b/pkgs/servers/tt-rss/plugin-feediron/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "tt-rss-plugin-feediron";
> +  version = "v1.32";
> +
> +  src = fetchFromGitHub {
> +    owner = "feediron";
> +    repo = "ttrss_plugin-feediron";
> +    rev = version;

```suggestion
    rev = "v${version}";
```
