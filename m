From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ctlptl: init at 0.8.6
Date: Fri, 02 Sep 2022 02:32:02 +0000
Message-ID: <167427.rc961236847@nixpkgs.nixlore.dev>
In-Reply-To: <167427.patch.3c28d6ac9bbd@nixpkgs.nixlore.dev>
References: <167427@nixpkgs.nixlore.dev> <167427.patch.3c28d6ac9bbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167427#discussion_r961236847
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ctlptl/default.nix b/pkgs/development/tools/ctlptl/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    "-X main.version=${version}"
> +  ];
> +
> +  meta = with pkgs.lib; {
> +    description = "CLI for declaratively setting up local Kubernetes clusters";
> +    homepage = "https://github.com/tilt-dev/ctlptl";
> +    license = licenses.asl20;
> +    platforms = platforms.unix;

```suggestion
```
