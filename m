From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: find prefixed nm when cross compiling
Date: Sun, 13 Dec 2020 10:15:53 +0000
Message-ID: <106804.r550905168@nixpkgs.nixlore.dev>
In-Reply-To: <106804@nixpkgs.nixlore.dev>
References: <106804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106804#pullrequestreview-550905168
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Fixes the build.  (not musl, as there's a different problem)  LLVM isn't found, but let's not block this fix because of that.

EDIT: musl builds for me after 37dfd61f02d.

Reviewed-by: vcunat <vcunat@users.noreply.github.com>
