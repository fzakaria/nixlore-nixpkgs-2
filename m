From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] soundfont-arachno: init at 1.0
Date: Wed, 04 Oct 2023 09:24:53 +0000
Message-ID: <258963.rc1345489126@nixpkgs.nixlore.dev>
In-Reply-To: <258963@nixpkgs.nixlore.dev>
References: <258963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258963#discussion_r1345489126
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/licenses.nix b/lib/licenses.nix
> @@ -118,6 +118,11 @@ in mkLicense lset) ({
>      fullName = "Apache License 2.0 with LLVM Exceptions";
>    };
>  
> +  arachnosoft = {
> +    fullName = "Arachnosoft License";
> +    url = "http://www.arachnosoft.com/main/download.php?id=soundfont-sf2"; # license included in sources
> +  };

I think people (and programs) will expect the license URL to be a place where the text of the license can be seen, not a software download, so if this license is not online at all, it probably makes more sense to just use `licenses.free` or `licenses.unfree`.
