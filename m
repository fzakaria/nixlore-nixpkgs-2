From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] starspace: init at 8aee0a950aa607c023e5c91cff518bec335b5df5
Date: Sun, 17 Jan 2021 17:51:09 +0000
Message-ID: <109651.rc559215186@nixpkgs.nixlore.dev>
In-Reply-To: <109651.patch.f8b69fa6d2fc@nixpkgs.nixlore.dev>
References: <109651@nixpkgs.nixlore.dev> <109651.patch.f8b69fa6d2fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109651#discussion_r559215186
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/machine-learning/starspace/default.nix b/pkgs/applications/science/machine-learning/starspace/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  pname = "starspace";
> +  version = "20210117-${lib.strings.substring 0 7 rev}";
> +  rev = "8aee0a950aa607c023e5c91cff518bec335b5df5";
> +
> +  src = fetchFromGitHub {
> +    owner = "facebookresearch";
> +    repo = "starspace";
> +    inherit rev;

```suggestion
    rev = "8aee0a950aa607c023e5c91cff518bec335b5df5";
```
