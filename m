From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Issue template improvements
Date: Thu, 08 Dec 2022 00:03:45 +0000
Message-ID: <204460.rc1042795879@nixpkgs.nixlore.dev>
In-Reply-To: <204460.patch.483c606a948e@nixpkgs.nixlore.dev>
References: <204460@nixpkgs.nixlore.dev> <204460.patch.483c606a948e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204460#discussion_r1042795879
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/ISSUE_TEMPLATE/out_of_date_package_report.md b/.github/ISSUE_TEMPLATE/out_of_date_package_report.md
> @@ -1,45 +1,39 @@
> [...]
> 
> +##### Package details
> 
> -###### Checklist
> -
> -
> -
> +- Package name:

All of this seems redundant, given the package name and versions are already in the title.

I think this whole template needs to be reworked. What about this: Instead of scattering non-linear instructions all over the place, provide a major comment listing all steps to perform to collect the required information and where to put it. There should be no redundancies, because these are opportunities for errors and annoyance.
