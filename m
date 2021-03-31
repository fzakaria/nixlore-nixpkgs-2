From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libtheora: Fix compilation when MACOSX_DEPLOYMENT_TARGET=11
Date: Wed, 31 Mar 2021 11:11:32 +0000
Message-ID: <118132.c810981774@nixpkgs.nixlore.dev>
In-Reply-To: <118132@nixpkgs.nixlore.dev>
References: <118132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118132#issuecomment-810981774
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I thought it might be better to submit this separately?

This is a good idea even if it causes more rebuilds because we can easily review the changes and notice small breakages early rather than everything breaking at once if at all.

> I ran this, and got output that doesn't sound great

Please fetch the latest nixpkgs-review with an overlay from https://github.com/mic92/nixpkgs-review. The master branch no longer turns on sandbox on darwin which most likely caused your issue.
