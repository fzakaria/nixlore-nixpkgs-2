From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/79] Pantheon 6.0.2
Date: Wed, 04 Aug 2021 01:31:50 +0000
Message-ID: <130380.c892288795@nixpkgs.nixlore.dev>
In-Reply-To: <130380@nixpkgs.nixlore.dev>
References: <130380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130380#issuecomment-892288795
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> have you looked into the new locker? is it already packaged or maybe missing?

I don't think we need to package anything new, see https://github.com/elementary/gala/pull/809 (some gschema keys are later renamed, see https://github.com/elementary/gala/pull/813 and https://github.com/elementary/gala/pull/820, and later `org.freedesktop.ScreenSaver` interface was dropped, see https://github.com/elementary/gala/pull/911).

As locking actually works on my physical machine and on a VM, probably need to check whether some build inputs is missing / whether gala needs patching / whether this is an upstream issue / whether this is something not related to this PR. I guess we can check by using elementary OS 6 directly, testing on other machines, using other DEs and DMs, testing with a new user, etc, but to be honest I don't have much idea on it. 🤔
