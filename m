From: "TethysSvensson" <TethysSvensson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] busybox: 1.31.1 -> 1.32.0
Date: Sun, 22 Nov 2020 13:28:21 +0000
Message-ID: <104433.c731748614@nixpkgs.nixlore.dev>
In-Reply-To: <104433@nixpkgs.nixlore.dev>
References: <104433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104433#issuecomment-731748614
X-GitHub-Login: TethysSvensson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks good to me. It is a (hopefully simple) version bump with two patches removed.

What I've tested that:

* It builds
* A few of the applets work as expected
* The removed patches are in fact present upstream
* The fix for the udhcpc script still works as expected
