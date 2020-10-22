From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Added out-of-date package reports to github templates
Date: Thu, 22 Oct 2020 03:25:49 +0000
Message-ID: <100482.rc509857403@nixpkgs.nixlore.dev>
In-Reply-To: <100482.patch.7f271858cd32@nixpkgs.nixlore.dev>
References: <100482@nixpkgs.nixlore.dev> <100482.patch.7f271858cd32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100482#discussion_r509857403
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/ISSUE_TEMPLATE/out_of_date_package_report.md b/.github/ISSUE_TEMPLATE/out_of_date_package_report.md
> @@ -0,0 +1,48 @@
> +---
> +name: Out-of-date package reports
> +about: For packages that are out-of-date
> +title: ''
> +labels: '0.kind: out-of-date package'

```suggestion
labels: '9.needs: package (update)'
```
