From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] move-docs.sh: shellcheck 2166
Date: Tue, 20 Jul 2021 12:34:59 +0000
Message-ID: <130595.c883356969@nixpkgs.nixlore.dev>
In-Reply-To: <130595@nixpkgs.nixlore.dev>
References: <130595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130595#issuecomment-883356969
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I didn't mention it in every single PR but my idea was to try to get faster builds to verify that my changes at least build.

You are rebuilding stdenv everytime. It shouldn't matter which branch you are targeting. Both master and staging will take some time to build. I think the only difference is the deps for the stdenv.
