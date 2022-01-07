From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] root: explicitly opt-out GPL-licensed libraries/plugins
Date: Fri, 07 Jan 2022 04:04:47 +0000
Message-ID: <153787.c1007123756@nixpkgs.nixlore.dev>
In-Reply-To: <153787@nixpkgs.nixlore.dev>
References: <153787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153787#issuecomment-1007123756
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've heard that once you publish (?) your code which is linked to a GPL-licensed library, you must license all of it under the terms of GPL.

That's not correct.

You are always free to publish your code with a license as permissive as you like. However, if you distribute binaries that are linked to a piece of GPL code (see definition in the text of GPL for what that means), you must ensure that full source code would be possible to provide to the consumers under terms of GPL. Hence the license of the non-GPL components better be provided under "GPL-compatible" licenses.
