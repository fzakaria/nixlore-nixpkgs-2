From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github: use issue forms for templates
Date: Mon, 02 May 2022 22:33:21 +0000
Message-ID: <171258.rc863236308@nixpkgs.nixlore.dev>
In-Reply-To: <171258.patch.70f3d65f24ae@nixpkgs.nixlore.dev>
References: <171258@nixpkgs.nixlore.dev> <171258.patch.70f3d65f24ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171258#discussion_r863236308
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/ISSUE_TEMPLATE/out_of_date_package_report.yml b/.github/ISSUE_TEMPLATE/out_of_date_package_report.yml
> @@ -0,0 +1,53 @@
> [...]
> +
> +  - type: input
> +    attributes:
> +      label: Desired version
> +      description: What version does the package need to be updated to?
> +      placeholder: X.Y.Z
> +    validations:
> +      required: true

This is how it was before, so don't consider this a blocker but I'd love to not have these fields at all.

Arch Linux has a beautifully simple "flag out-of-date" button that simply tells the maintainer: "Hey, there's a new version. Do something about it."  
No forms required.

If you think about it, the maintainer will have to go to the source, copy version numbers etc. themselves anyways, so it's not like they *need* to know precisely which version it was before and which it should be.  
I don't think this bureaucracy is useful.
