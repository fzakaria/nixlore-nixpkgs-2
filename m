From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/workflows: add auto label merge conflicts
Date: Thu, 01 Oct 2020 00:55:27 +0000
Message-ID: <99064.c701723943@nixpkgs.nixlore.dev>
In-Reply-To: <99064@nixpkgs.nixlore.dev>
References: <99064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99064#issuecomment-701723943
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://docs.github.com/en/free-pro-team@latest/actions/reference/usage-limits-billing-and-administration#usage-limits

> API requests - You can execute up to 1000 API requests in an hour across all actions within a repository. If exceeded, additional API calls will fail, which might cause jobs to fail.

https://docs.github.com/en/free-pro-team@latest/actions/hosting-your-own-runners/about-self-hosted-runners#usage-limits

~~Self-hosted seems to have the same limit but it it counted separately from github-hosted.~~

Looks the 1000 does include self-hosted.
___
> Do we have a way to pay GitHub for more API quota?

No idea, sorry.
