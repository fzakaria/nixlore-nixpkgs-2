From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Fetcher testing
Date: Sun, 19 Sep 2021 18:33:51 +0000
Message-ID: <136022.rc711784940@nixpkgs.nixlore.dev>
In-Reply-To: <136022.patch.ac78ae80a43c@nixpkgs.nixlore.dev>
References: <136022@nixpkgs.nixlore.dev> <136022.patch.ac78ae80a43c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136022#discussion_r711784940
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/fetchers.chapter.md b/doc/builders/fetchers.chapter.md
> @@ -20,7 +28,7 @@ The main difference between `fetchurl` and `fetchzip` is in how they store the c
>  
>  `fetchpatch` works very similarly to `fetchurl` with the same arguments expected. It expects patch files as a source and performs normalization on them before computing the checksum. For example it will remove comments or other unstable parts that are sometimes added by version control systems and can change over time.
>  
> -Other fetcher functions allow you to add source code directly from a VCS such as subversion or git. These are mostly straightforward nambes based on the name of the command used with the VCS system. Because they give you a working repository, they act most like `fetchzip`.

This was 90% stating the obvious. I've preserved the essence of the last sentence.
