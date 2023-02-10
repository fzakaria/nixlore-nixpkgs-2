From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Fix Rust sysroot
Date: Fri, 10 Feb 2023 14:02:19 +0000
Message-ID: <215408.c1425853618@nixpkgs.nixlore.dev>
In-Reply-To: <215408@nixpkgs.nixlore.dev>
References: <215408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215408#issuecomment-1425853618
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think an issue is that is baked from a single `rustc`, so we aren't even the supporting the multiple `rustc`s we may have in Nixpkgs at a time correctly.

I'd say it'd really only make sense to support the latest in Nixpkgs, as we never really have any other versions (except if we need to fix regressions, but even then...)

> I think ideally yes we would have the test, but we would also have the IFD part as some sort of maintainer script that can be run to regenerate the thing as needed.

Do we do IFD in-tree or are you talking about your copy? (I can't find IFD in either.) What would this do over the `update-lockfile.sh` script -- as in, what needs IFD?
