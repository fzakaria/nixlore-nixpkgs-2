From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/i18n: don't build all supportedLocales by default
Date: Sun, 26 Jun 2022 14:17:34 +0000
Message-ID: <177318.c1166546870@nixpkgs.nixlore.dev>
In-Reply-To: <177318@nixpkgs.nixlore.dev>
References: <177318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177318#issuecomment-1166546870
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Shouldn't this have been announced here: [discourse.nixos.org/t/breaking-changes-announcement-for-unstable/17574](https://discourse.nixos.org/t/breaking-changes-announcement-for-unstable/17574)?

I didn't even know that thread existed.



> Either way, wouldn't it make more sense to default to something like:

Please do a PR with that.



> This broke any custom `extraLocaleSettings` (like `LC_PAPER` or `LC_TIME` etc.).

Presumable only when they are set to something other than your display language?
