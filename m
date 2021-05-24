From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add backporting action
Date: Mon, 24 May 2021 17:29:09 +0000
Message-ID: <124273.rc638140781@nixpkgs.nixlore.dev>
In-Reply-To: <124273.rc638115428@nixpkgs.nixlore.dev>
References: <124273@nixpkgs.nixlore.dev> <124273.rc638115428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124273#discussion_r638140781
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/backport.yml b/.github/workflows/backport.yml
> @@ -0,0 +1,20 @@
> +name: Backport
> +on:
> +  pull_request:
> +    types: [closed]
> +jobs:
> +  backport:
> +    name: Create backport PRs
> +    if: github.event.pull_request.merged == true

ah, okay.
