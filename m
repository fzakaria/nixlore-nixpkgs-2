From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texlive: use version info from tlpdb instead of hardcoding
Date: Sat, 01 Apr 2023 13:07:36 +0000
Message-ID: <206763.c1492966518@nixpkgs.nixlore.dev>
In-Reply-To: <206763@nixpkgs.nixlore.dev>
References: <206763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206763#issuecomment-1492966518
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased against staging, and apologies to all the people I have just pinged by accident. Note that the tests used to pass on master.

This includes the fix for texlive's `extraVersion` which we forgot to change during the last update.
