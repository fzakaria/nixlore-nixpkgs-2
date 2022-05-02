From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github: use issue forms for templates
Date: Mon, 02 May 2022 22:25:05 +0000
Message-ID: <171258.rc863232883@nixpkgs.nixlore.dev>
In-Reply-To: <171258.patch.70f3d65f24ae@nixpkgs.nixlore.dev>
References: <171258@nixpkgs.nixlore.dev> <171258.patch.70f3d65f24ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171258#discussion_r863232883
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/ISSUE_TEMPLATE/packaging_request.yml b/.github/ISSUE_TEMPLATE/packaging_request.yml
> @@ -0,0 +1,52 @@
> [...]
> +    attributes:
> +      label: Platforms
> +      description: Platforms supported by the project. Please tick at least one.
> +      options:
> +        - label: Linux
> +        - label: Darwin
> +    validations:
> +      required: true

Not sure about requiring these, they're just nice to haves IMO. If they already know this info, reporters will likely quickly fill it in without being required to do so.  
*Requiring* them to fetch this information otherwise only serves to generate unnecessary friction I think.
