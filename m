From: "danth" <danth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github: use issue forms for templates
Date: Tue, 03 May 2022 15:44:39 +0000
Message-ID: <171258.rc863919758@nixpkgs.nixlore.dev>
In-Reply-To: <171258.rc863229429@nixpkgs.nixlore.dev>
References: <171258@nixpkgs.nixlore.dev> <171258.rc863229429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171258#discussion_r863919758
X-GitHub-Login: danth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/ISSUE_TEMPLATE/bug_report.yml b/.github/ISSUE_TEMPLATE/bug_report.yml
> @@ -0,0 +1,59 @@
> [...]
> +  - type: input
> +    attributes:
> +      label: Notify maintainers
> +      description: |
> +        Please @ people who are in the `meta.maintainers` list of the offending package or module.
> +        If in doubt, check `git blame` for whoever last touched something.
> +    validations:
> +      required: true

Perhaps we should suggest using [search.nixos.org](https://search.nixos.org/packages?channel=unstable&show=hello&from=0&size=50&sort=relevance&type=packages&query=hello) as an easier way to find maintainers. The link on each maintainer's name leads to their GitHub profile; we could even get the website modified so that their GitHub usernames are displayed directly.

As you said, some packages don't actually have any maintainers, so this field probably shouldn't be strictly required.
