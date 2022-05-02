From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github: use issue forms for templates
Date: Mon, 02 May 2022 22:22:03 +0000
Message-ID: <171258.rc863231632@nixpkgs.nixlore.dev>
In-Reply-To: <171258.patch.70f3d65f24ae@nixpkgs.nixlore.dev>
References: <171258@nixpkgs.nixlore.dev> <171258.patch.70f3d65f24ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171258#discussion_r863231632
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/ISSUE_TEMPLATE/packaging_request.yml b/.github/ISSUE_TEMPLATE/packaging_request.yml
> @@ -0,0 +1,52 @@
> [...]
> +
> +  - type: input
> +    attributes:
> +      label: Homepage URL
> +      description: Homepage of the project. Can be its source repository if the project does not have a dedicated homepage.
> +      placeholder: https://example.com/
> +    validations:
> +      required: true

Often times source code == home page. No need to duplicate that.
