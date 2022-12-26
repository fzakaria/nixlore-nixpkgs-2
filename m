From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: set reasonable default features
Date: Mon, 26 Dec 2022 17:27:32 +0000
Message-ID: <207831.c1365297494@nixpkgs.nixlore.dev>
In-Reply-To: <207831@nixpkgs.nixlore.dev>
References: <207831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207831#issuecomment-1365297494
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Mass rebuild -> target staging branch.

That is surprising in multiple ways.

I did run the old maintainers script that supposedly checks rebuild amounts. It didn't look too bad.

Apparently `fetchgit` is using this "fuller" featured git executable instead of a minimal variant that doesn't ship things like git-send-email. There I'd fully agree that it is not needed and shouldn't be required. Maybe worth some follow-up work...
