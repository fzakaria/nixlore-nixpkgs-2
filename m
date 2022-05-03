From: "danth" <danth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github: use issue forms for templates
Date: Tue, 03 May 2022 15:45:48 +0000
Message-ID: <171258.rc863920850@nixpkgs.nixlore.dev>
In-Reply-To: <171258.rc863231632@nixpkgs.nixlore.dev>
References: <171258@nixpkgs.nixlore.dev> <171258.rc863231632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171258#discussion_r863920850
X-GitHub-Login: danth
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

I agree. Either a link to the source code or the homepage would be sufficient.

I made two separate fields simply because that was what was in the old template.
