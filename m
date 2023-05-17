From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yai: init at 0.6.0
Date: Wed, 17 May 2023 07:40:45 +0000
Message-ID: <228289.rc1196076277@nixpkgs.nixlore.dev>
In-Reply-To: <228289.patch.efd36a73241f@nixpkgs.nixlore.dev>
References: <228289@nixpkgs.nixlore.dev> <228289.patch.efd36a73241f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228289#discussion_r1196076277
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/yai/default.nix b/pkgs/tools/misc/yai/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +buildGoModule rec {
> +  pname = "yai";
> +  version = "0.6.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "ekkinox";
> +    repo = pname;
> +    rev = "${version}";

```suggestion
    rev = version;
```
