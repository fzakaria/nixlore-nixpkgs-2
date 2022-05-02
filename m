From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github: use issue forms for templates
Date: Mon, 02 May 2022 22:14:50 +0000
Message-ID: <171258.rc863227989@nixpkgs.nixlore.dev>
In-Reply-To: <171258.patch.70f3d65f24ae@nixpkgs.nixlore.dev>
References: <171258@nixpkgs.nixlore.dev> <171258.patch.70f3d65f24ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171258#discussion_r863227989
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/ISSUE_TEMPLATE/bug_report.yml b/.github/ISSUE_TEMPLATE/bug_report.yml
> @@ -0,0 +1,59 @@
> [...]
> +      required: false
> +
> +  - type: textarea
> +    attributes:
> +      label: Metadata
> +      description: Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result here.
> +    validations:
> +      required: true

Marking this as required introduces unnecessary overhead for Nixpkgs maintainers who just want to communicate about/track issues on master.
