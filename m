From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] .github/workflows/labels.yml: label PRs
Date: Sun, 14 Feb 2021 03:49:51 +0000
Message-ID: <113077.rc575748234@nixpkgs.nixlore.dev>
In-Reply-To: <113077.patch.2ec40a83807f@nixpkgs.nixlore.dev>
References: <113077@nixpkgs.nixlore.dev> <113077.patch.2ec40a83807f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113077#discussion_r575748234
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/labels.yml b/.github/workflows/labels.yml
> @@ -0,0 +1,14 @@
> [...]
> +
> +on:
> +  pull_request_target:
> +
> +jobs:
> +  labels:
> +    runs-on: ubuntu-latest
> +    if: github.repository_owner == 'NixOS'

Does this mean it'll only labels PRs which are made from branches within the NixOS organization?
