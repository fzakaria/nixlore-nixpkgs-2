From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] switch-to-configuration: move all code to main function
Date: Fri, 03 Sep 2021 07:30:02 +0000
Message-ID: <136478.rc701656525@nixpkgs.nixlore.dev>
In-Reply-To: <136478.patch.67fe00e5ec52@nixpkgs.nixlore.dev>
References: <136478@nixpkgs.nixlore.dev> <136478.patch.67fe00e5ec52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136478#discussion_r701656525
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/switch-to-configuration.pl b/nixos/modules/system/activation/switch-to-configuration.pl
> @@ -136,358 +107,395 @@ sub fingerprintUnit {
> [...]
> -    syslog(LOG_NOTICE, "finished switching to system configuration $out");
> -} else {
> -    syslog(LOG_ERR, "switching to system configuration $out failed (status $res)");
> +    exit $res;
>  }
> 
> -exit $res;
> +main

```suggestion
main(@ARGV);
```
