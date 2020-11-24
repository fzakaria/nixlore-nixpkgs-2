From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09, staging] glibc: fix CVE-2020-6096
Date: Tue, 24 Nov 2020 06:43:18 +0000
Message-ID: <104685.c732688576@nixpkgs.nixlore.dev>
In-Reply-To: <104685@nixpkgs.nixlore.dev>
References: <104685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104685#issuecomment-732688576
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I see you [decided](https://github.com/NixOS/nixpkgs/pull/103539) for a single patch instead of the whole upstream 2.31 branch?  I hope we won't be missing some important fix, but anyway... such changes can come later.

Detail: our aarch64 rebuild will take quite a long time, considering that the platform isn't said to be affected, but if you don't hurry, the non-conditional patching does appear cleanr.
