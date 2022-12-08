From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Issue template improvements
Date: Thu, 08 Dec 2022 00:05:47 +0000
Message-ID: <204460.rc1042796888@nixpkgs.nixlore.dev>
In-Reply-To: <204460.patch.483c606a948e@nixpkgs.nixlore.dev>
References: <204460@nixpkgs.nixlore.dev> <204460.patch.483c606a948e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204460#discussion_r1042796888
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/ISSUE_TEMPLATE/out_of_date_package_report.md b/.github/ISSUE_TEMPLATE/out_of_date_package_report.md
> @@ -1,45 +1,39 @@
> [...]
> -title: ''
> +title: 'Update request: PACKAGENAME OLDVERSION → NEWVERSION'
>  labels: '9.needs: package (update)'
>  assignees: ''
>  
>  ---
>  
> +##### Package details

If we rework this template as I proposed in the other comment, we may not need any headings at all, or maybe at most for the section listing maintainers. And in that case it may as well be `##`.

The note for maintainers at the end could also be less prominent:

```
---

Maintainers: Please reference this issue in your pull request.
```
