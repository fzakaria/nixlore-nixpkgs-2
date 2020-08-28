From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python37Packages.tensorflow: 1.15.2 Fix
Date: Fri, 28 Aug 2020 11:16:48 +0000
Message-ID: <96273.c682469816@nixpkgs.nixlore.dev>
In-Reply-To: <96273@nixpkgs.nixlore.dev>
References: <96273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96273#issuecomment-682469816
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have tried to move numpy override inside tensorflow itself. I hope this will resolve this concern.

The issue is that if somebody uses the tensorflow *and* numpy derivations, that two versions of numpy end up in Python's path. Python does not have versioned imports.
