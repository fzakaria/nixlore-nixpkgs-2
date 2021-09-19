From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_submitting-changes.chapter.md:_add_rules_of_thu?= =?utf-8?q?mb_for_master/staging_=E2=80=A6?=
Date: Sun, 19 Sep 2021 20:56:01 +0000
Message-ID: <138052.rc711801776@nixpkgs.nixlore.dev>
In-Reply-To: <138052.rc709611558@nixpkgs.nixlore.dev>
References: <138052@nixpkgs.nixlore.dev> <138052.rc709611558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138052#discussion_r711801776
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/contributing/submitting-changes.chapter.md b/doc/contributing/submitting-changes.chapter.md
> @@ -234,6 +234,15 @@ digraph {
> [...]
>  The `master` branch is the main development branch. It should only see non-breaking commits that do not cause mass rebuilds.
>  
> +The guideline for proposed change is good for `master` branch:
> +
> +- Rebuild count is less than 1000 dependent 1000.
> +- Rebuild count is between 1000 and 2000 lightweight packages (like python depends) and does not contain heavyweight package rebuilds (like `chromium` or `firefox`).
> +- Kernel updates (they usually trigger about 2000 rebuilds).
> +- Security fixes.

Changed to somewhat vague `Urgent security fixes. `. People doing security fixes probably know the implications and finer details.
