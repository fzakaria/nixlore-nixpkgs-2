From: "iFreilicht" <iFreilicht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] [RFC 140 2b] `pkgs/by-name`: Automated migration
Date: Mon, 30 Oct 2023 11:00:27 +0000
Message-ID: <211832.rc1376025075@nixpkgs.nixlore.dev>
In-Reply-To: <211832.patch.fd7080ee2363@nixpkgs.nixlore.dev>
References: <211832@nixpkgs.nixlore.dev> <211832.patch.fd7080ee2363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211832#discussion_r1376025075
X-GitHub-Login: iFreilicht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/backport.yml b/.github/workflows/backport.yml
> @@ -17,7 +17,7 @@ jobs:
>        contents: write # for korthout/backport-action to create branch
>        pull-requests: write # for korthout/backport-action to create PR to backport
>      name: Backport Pull Request
> -    if: github.repository_owner == 'NixOS' && github.event.pull_request.merged == true && (github.event_name != 'labeled' || startsWith('backport', github.event.label.name))

I think this should be changed back after this PR has been merged, otherwise this workflow might run in every contributors repo as well, right?
