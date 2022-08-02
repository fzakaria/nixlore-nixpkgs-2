From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] terraform-full: remove
Date: Tue, 02 Aug 2022 09:18:11 +0000
Message-ID: <184649.rc935317100@nixpkgs.nixlore.dev>
In-Reply-To: <184649.rc935307579@nixpkgs.nixlore.dev>
References: <184649@nixpkgs.nixlore.dev> <184649.rc935307579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184649#discussion_r935317100
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/update-terraform-providers.yml b/.github/workflows/update-terraform-providers.yml
> @@ -39,7 +39,7 @@ jobs:
>  
>              Check that all providers build with:
>              ```
> -            @ofborg build terraform-full
> +            @ofborg build terraform.full

No, it does work locally but ofborg doesn't like it. I think that's why I was using `terraform-full` originally.
