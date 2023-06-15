From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tart: init at 1.6.0
Date: Thu, 15 Jun 2023 13:29:13 +0000
Message-ID: <237895.rc1231017154@nixpkgs.nixlore.dev>
In-Reply-To: <237895.patch.f8eadce2780e@nixpkgs.nixlore.dev>
References: <237895@nixpkgs.nixlore.dev> <237895.patch.f8eadce2780e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237895#discussion_r1231017154
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/licenses.nix b/lib/licenses.nix
> @@ -615,6 +615,12 @@ in mkLicense lset) ({
>      free = true;
>    };
>  
> +  fairsource09 = {
> +    fullName = "Fair Source License, version 0.9";
> +    url = "https://fair.io/v0.9.txt";
> +    free = false;

```suggestion
    free = false;
    redistributable = true;
```

> **How is the Fair Source License different from dual GPL/commercial licensing?**
> ... You can redistribute the software, too—all without having to figure out complicated open-source terms. ...

I think this is safe to redistribute
