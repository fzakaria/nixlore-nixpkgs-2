From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gomplate: init at 3.8.0
Date: Fri, 02 Oct 2020 21:39:26 +0000
Message-ID: <99402.c702969846@nixpkgs.nixlore.dev>
In-Reply-To: <99402@nixpkgs.nixlore.dev>
References: <99402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99402#issuecomment-702969846
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to make some suggestions using the built in code suggestions feature but it was pretty messy so I put them on another branch for you to look through:
https://github.com/06kellyjac/nixpkgs/commits/ris-gomplate-init

* gomplate: move vendorSha256 next to src
I prefer the `vendorSha256` next to `src` and I always see them together.

* gomplate: clean up meta
Can just do the `with stdenv.lib` on meta once to make things cleaner.

* gomplate: add version info
The `rev` was only useful in `src` so usually I'd move it in there, but it's actually useful for feeding gomplate it's version.
Sets `github.com/hairyhenderson/gomplate/v3/version.Version=v3.8.0` using existing values

![image](https://user-images.githubusercontent.com/9866621/94971840-e62fdc80-04ff-11eb-824c-93e7ffc81b33.png)


Feel free to cherrypick these commits or copy/paste :slightly_smiling_face:
