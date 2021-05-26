From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fn-cli: init at 0.6.6
Date: Wed, 26 May 2021 09:27:42 +0000
Message-ID: <124447.rc639556026@nixpkgs.nixlore.dev>
In-Reply-To: <124447.patch.53548f6755c2@nixpkgs.nixlore.dev>
References: <124447@nixpkgs.nixlore.dev> <124447.patch.53548f6755c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124447#discussion_r639556026
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/fn-cli/default.nix b/pkgs/applications/networking/cluster/fn-cli/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    license = licenses.asl20;
> +    maintainers = [ maintainers.c4605 ];
> +  };
> +
> +  src = fetchFromGitHub {
> +    owner = "fnproject";
> +    repo = "cli";
> +    rev = "${version}";

```suggestion
    rev = version";
```
