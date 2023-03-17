From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maintainers: keep sorted
Date: Fri, 17 Mar 2023 03:45:25 +0000
Message-ID: <218308.rc1139669579@nixpkgs.nixlore.dev>
In-Reply-To: <218308.rc1136677765@nixpkgs.nixlore.dev>
References: <218308@nixpkgs.nixlore.dev> <218308.rc1136677765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218308#discussion_r1139669579
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/check-maintainers-sorted.yaml b/.github/workflows/check-maintainers-sorted.yaml
> @@ -0,0 +1,31 @@
> +name: "Check that maintainer list is sorted"
> +
> +on:
> +  pull_request_target:

I'd suggest changing this back to `pull_request_target` as `pull_request` doesn't run without approval for new contributors.

[check-maintainers-sorted](https://github.com/NixOS/nixpkgs/actions/workflows/check-maintainers-sorted.yaml)
