From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: add 9p virtfs support on Darwin
Date: Tue, 01 Feb 2022 15:05:59 +0000
Message-ID: <122420.c1026942009@nixpkgs.nixlore.dev>
In-Reply-To: <122420@nixpkgs.nixlore.dev>
References: <122420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122420#issuecomment-1026942009
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LionsAd okay, I've updated my 9p-darwin branch at https://gitlab.com/wwcohen/qemu/-/commits/9p-darwin to use the pthread_fchdir_np provided by Apple, and added a check to meson to ensure that this exists before trying to include virtfs at compile.

I believe that all that remains, now, is to address https://lists.gnu.org/archive/html/qemu-devel/2022-01/msg06221.html (and add a public contributions email address!) I'll start looking a little more into the dirent but this is very much out of my area of expertise, so your help would still be very much appreciated!
