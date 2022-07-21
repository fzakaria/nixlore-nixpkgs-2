From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rain: init at 1.2.0
Date: Thu, 21 Jul 2022 21:41:24 +0000
Message-ID: <182351.rc927124855@nixpkgs.nixlore.dev>
In-Reply-To: <182351.patch.214c291f5564@nixpkgs.nixlore.dev>
References: <182351@nixpkgs.nixlore.dev> <182351.patch.214c291f5564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182351#discussion_r927124855
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rain/default.nix b/pkgs/development/tools/rain/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  };
> +
> +  meta = with lib; {
> +    description = "A development workflow tool for working with AWS CloudFormation.";
> +    homepage = "https://github.com/aws-cloudformation/rain";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ jiegec ];
> +    platforms = lib.platforms.unix;

```suggestion
    platforms = platforms.unix;
```
