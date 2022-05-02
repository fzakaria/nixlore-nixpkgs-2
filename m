From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github: use issue forms for templates
Date: Mon, 02 May 2022 22:18:05 +0000
Message-ID: <171258.rc863229959@nixpkgs.nixlore.dev>
In-Reply-To: <171258.rc863229429@nixpkgs.nixlore.dev>
References: <171258@nixpkgs.nixlore.dev> <171258.rc863229429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171258#discussion_r863229959
X-GitHub-Login: Atemu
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

A better policy might be to achieve maintainer/people who know about the topic at hand is to use the assignee system and have maintainers assign them based on experience (I know this person maintains/knows a lot about about *x*) for this but that would be a topic for an RFC I think.
