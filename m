From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] masscan: fix build on darwin
Date: Fri, 19 Nov 2021 22:32:43 +0000
Message-ID: <146664.c974516299@nixpkgs.nixlore.dev>
In-Reply-To: <146664@nixpkgs.nixlore.dev>
References: <146664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146664#issuecomment-974516299
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Shouldn't this be fixed upstream or is this specific to Nixpkgs somehow?

This is specific to nixpkgs, because upstream uses the BSD `install` command, but nixpkgs use GNU `install` on all systems, so the patch makes the build work with the later.

Edit: on macOS, I mean.
