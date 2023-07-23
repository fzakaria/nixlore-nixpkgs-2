From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/fonts: rename fonts.fonts option to fonts.packages, other cleanups
Date: Sun, 23 Jul 2023 20:28:16 +0000
Message-ID: <244332.c1646952360@nixpkgs.nixlore.dev>
In-Reply-To: <244332@nixpkgs.nixlore.dev>
References: <244332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244332#issuecomment-1646952360
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not sure why the evaluation succeeded, it shouldn't have with those missed.

> Also, should we handle this gracefully, with a deprecation message?

This should already be the case with the mkRenamedOptionModule

> And it should be mentioned in the release notes for the next NixOS version, I believe?

Upsi, missed that. I thought I already wrote that, maybe I didn't commit it.
