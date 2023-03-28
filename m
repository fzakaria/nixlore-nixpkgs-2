From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayland: build libraries on darwin
Date: Tue, 28 Mar 2023 12:43:10 +0000
Message-ID: <223304.c1486819211@nixpkgs.nixlore.dev>
In-Reply-To: <223304@nixpkgs.nixlore.dev>
References: <223304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223304#issuecomment-1486819211
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 1. Open an upstream PR anyway

There are currently four upstream MRs for the macOS port. While [!290](https://gitlab.freedesktop.org/wayland/wayland/-/merge_requests/290) and !254 are (much heavier) supersets of the patch in this PR, [!303](https://gitlab.freedesktop.org/wayland/wayland/-/merge_requests/303) clearly forms a subset, so I'd rather wait for it to be merged first. Also, since all of them are stalled, I don't think there's a need for opening a fifth MR.

> 2. Use the patch generated from the upstream commit, so that in the future rebasing the patch is easy (`git am` to release tag, rebase, `git format-patch`)

This could be troublesome if we consider BSDs in the future, as patches from different MRs might overlap or not be compatible.
