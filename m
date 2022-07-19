From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: pass --with-build-sysroot=/
Date: Tue, 19 Jul 2022 08:51:38 +0000
Message-ID: <181943.r1043063717@nixpkgs.nixlore.dev>
In-Reply-To: <181943@nixpkgs.nixlore.dev>
References: <181943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181943#pullrequestreview-1043063717
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for sorting this out, @trofi.

This is such a "spooky action at a distance" that we really ought to force gcc's build to fail if it cannot find the glibc headers.  Do you know if there is a configure option we can pass to gcc to prevent it from silently disabling features instead of reporting an error?
