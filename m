From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Issue template improvements
Date: Thu, 15 Dec 2022 22:30:33 +0000
Message-ID: <204460.rc1050201005@nixpkgs.nixlore.dev>
In-Reply-To: <204460.rc1042790964@nixpkgs.nixlore.dev>
References: <204460@nixpkgs.nixlore.dev> <204460.rc1042790964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204460#discussion_r1050201005
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/ISSUE_TEMPLATE/out_of_date_package_report.md b/.github/ISSUE_TEMPLATE/out_of_date_package_report.md
> @@ -1,45 +1,39 @@
> [...]
> -
> +- Package name:
> 
> -- [ ] Checked the [nixpkgs master branch](https://github.com/NixOS/nixpkgs)
> +- Current version:
> +- Desired version:
> +
> +

I figured that people who don't know what backporting is will most likely answer that question with a no. I could try to come up with a version that asks something like "are you on stable?" in a way that no knowledge about the concept of backport is needed to accurately fill it out.
