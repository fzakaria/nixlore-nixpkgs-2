From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.scikitlearn: disable flaky test
Date: Wed, 19 May 2021 08:18:52 +0000
Message-ID: <122687.r662890064@nixpkgs.nixlore.dev>
In-Reply-To: <122687@nixpkgs.nixlore.dev>
References: <122687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122687#pullrequestreview-662890064
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I got myself a macos now and found a few more tests that need to be disabled.
I guess the mysterious crash you guys have encountered might be caused by an invalid syntax in `disabledTests`.
It now builds on my macos.
(My machine was crashing on the NuSVC and memmap tests previously as well)
