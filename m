From: "ariutta" <ariutta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlint: 0.1.10 -> 0.2.0
Date: Sun, 28 Mar 2021 19:57:03 +0000
Message-ID: <116785.c808950532@nixpkgs.nixlore.dev>
In-Reply-To: <116785@nixpkgs.nixlore.dev>
References: <116785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116785#issuecomment-808950532
X-GitHub-Login: ariutta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

##### Reviewed points

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package build on x86_64
- [x] executables tested on x86_64
- [ ] all depending packages build

##### Comments
Hi @purcell, you're the creator of SQLint, right? The library is helpful, and it's great to see the creator also maintaining it here.

It's taken me awhile to review this, because I'm not an expert in either Ruby or Nix. SQLint built and ran correctly with this update for NixOS 19.09. I didn't test anything else.

The change you made ("selects either the old or new libpg_query according to the gem version") means that this pull request no longer affects the [two packages that initially failed](https://github.com/NixOS/nixpkgs/pull/116785#issuecomment-802352397) (gitlab and gitlab-ee), correct? I also don't know whether gitlab-pg_query is required. Maybe @fpletz would know.

If gitlab and gitlab-ee no longer fail, then this looks good.
