From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: some PRs made by backport action aren't checked automatically
Date: Thu, 28 Nov 2024 15:22:43 +0000
Message-ID: <148482.c2506357493@nixpkgs.nixlore.dev>
In-Reply-To: <148482@nixpkgs.nixlore.dev>
References: <148482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148482#issuecomment-2506357493
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GitHub Actions will not run for PRs created by GitHub Actions to prevent an infinite recursion scenario.

Wondering if that could be sidestepped with a GitHub App.
