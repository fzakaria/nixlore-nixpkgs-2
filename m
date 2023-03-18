From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maintainers: keep sorted
Date: Sat, 18 Mar 2023 12:01:35 +0000
Message-ID: <218308.rc1141007120@nixpkgs.nixlore.dev>
In-Reply-To: <218308.rc1136677765@nixpkgs.nixlore.dev>
References: <218308@nixpkgs.nixlore.dev> <218308.rc1136677765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218308#discussion_r1141007120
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

> the full CI has to be run at least once anyway

I don't understand what this means?

> package meta checks in ofborg also need approval

I don't understand this either?

> are we missing something where approval-less runs are really useful

For new contributors this check only running if someone manually approves it (and keeps reapproving it for new pushes). It's easy to overlook that this check hasn't run and merge a PR with an entry in the wrong place which will then cause other PRs to fail. These sorts of problems are why the the other actions use pull_request_target.
