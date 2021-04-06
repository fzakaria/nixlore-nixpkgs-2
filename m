From: "cript0nauta" <cript0nauta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpv: 0.33 -> 0.33.1 (security fix)
Date: Tue, 06 Apr 2021 19:03:05 +0000
Message-ID: <118639.c814367886@nixpkgs.nixlore.dev>
In-Reply-To: <118639@nixpkgs.nixlore.dev>
References: <118639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118639#issuecomment-814367886
X-GitHub-Login: cript0nauta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Check if 0.33 is a release with lots of breaking changes (if not, we can just go to 0.33.1 on 20.09) or try to identify the patch with the fix and try to apply it to 0.32 on 20.09

The commit fixing the vulnerability is https://github.com/mpv-player/mpv/commit/d0c530919d8cd4d7a774e38ab064e0fabdae34e6. I confirmed that I can cherrypick it into v0.32. Adding this patch to 20.09 looks like the most sensible decision.
