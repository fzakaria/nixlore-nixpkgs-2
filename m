From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27: mark as vulnerable/insecure
Date: Sat, 07 Jan 2023 12:38:12 +0000
Message-ID: <201859.c1374467416@nixpkgs.nixlore.dev>
In-Reply-To: <201859@nixpkgs.nixlore.dev>
References: <201859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201859#issuecomment-1374467416
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I looked at a few other packages mentioned in this PR that used scons, and they all used a patch from upstream or a PR or such. Is there a way to make nova-filters use python3 without patching the source? I don't speak python at all, you see.

Needed just a small patch in the sources: https://github.com/NixOS/nixpkgs/pull/209470

Edit: I missed https://github.com/NixOS/nixpkgs/pull/209248 :facepalm:. Closing this PR.
