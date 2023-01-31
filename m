From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ponyc: fix test on darwin
Date: Tue, 31 Jan 2023 04:20:09 +0000
Message-ID: <213714.rc1091434417@nixpkgs.nixlore.dev>
In-Reply-To: <213714.patch.b5c4ce7ee623@nixpkgs.nixlore.dev>
References: <213714@nixpkgs.nixlore.dev> <213714.patch.b5c4ce7ee623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213714#discussion_r1091434417
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ponyc/disable-tests.patch b/pkgs/development/compilers/ponyc/disable-tests.patch
> @@ -1,16 +0,0 @@
> [...]
> ---- a/packages/net/_test.pony
> -+++ b/packages/net/_test.pony
> -@@ -26,11 +26,6 @@ actor \nodoc\ Main is TestList
> -       test(_TestTCPThrottle)
> -     end
> - 
> --    // Tests below exclude osx and are listed alphabetically
> --    ifdef not osx then

Is the name of the patch misleading and applying the patch or it disable it ?
