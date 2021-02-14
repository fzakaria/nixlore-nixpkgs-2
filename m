From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] .github/workflows/labels.yml: label PRs
Date: Sun, 14 Feb 2021 03:50:36 +0000
Message-ID: <113077.rc575748278@nixpkgs.nixlore.dev>
In-Reply-To: <113077.rc575748234@nixpkgs.nixlore.dev>
References: <113077@nixpkgs.nixlore.dev> <113077.rc575748234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113077#discussion_r575748278
X-GitHub-Login: zowoq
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

No, it just blocks the action from running in PRs in peoples forks.

We have the same thing in `editorconfig`, etc 

https://github.com/NixOS/nixpkgs/blob/e0c050583f75e6f69857d05a0e1a33f174eba74b/.github/workflows/editorconfig.yml#L11
