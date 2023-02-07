From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Issue template improvements
Date: Tue, 07 Feb 2023 14:44:55 +0000
Message-ID: <204460.rc1098757651@nixpkgs.nixlore.dev>
In-Reply-To: <204460.rc1042795879@nixpkgs.nixlore.dev>
References: <204460@nixpkgs.nixlore.dev> <204460.rc1042795879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204460#discussion_r1098757651
X-GitHub-Login: piegamesde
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

The title of an issue should summarize an issue's content and thus not provide any new information after having read the issue. This is what I mean with "redundant by design". In this case, the relevant summarizing information are the package name and outdated/fresh versions.

And yes, there's always the possibility to mess up an issue title, but there's also the possibility to edit it later on. Nothing on that is new or specific to this template IMO.
