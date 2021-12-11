From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitlab-runner: 14.5.0 -> 14.5.2
Date: Sat, 11 Dec 2021 08:44:16 +0000
Message-ID: <150201.c991554598@nixpkgs.nixlore.dev>
In-Reply-To: <150201@nixpkgs.nixlore.dev>
References: <150201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150201#issuecomment-991554598
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yayayayaka THe problem is that gitlab-runner tries to [patch the source code of go iself](https://gitlab.com/gitlab-org/gitlab-runner/-/commit/12d31d0daa1c46d154327dddaeee0b121d56172e#449547699b38548189136567417321b896e07430). This doesn't work in Nix. But to be honest I think it won't work in most distributions.

This needs some more investigation how to properly solve.
