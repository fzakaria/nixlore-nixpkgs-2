From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] find-cursor: init at 1.6
Date: Thu, 08 Oct 2020 10:40:10 +0000
Message-ID: <100002.rc501620854@nixpkgs.nixlore.dev>
In-Reply-To: <100002.r504649595@nixpkgs.nixlore.dev>
References: <100002@nixpkgs.nixlore.dev> <100002.r504649595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100002#discussion_r501620854
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/find-cursor/man.patch b/pkgs/tools/X11/find-cursor/man.patch
> @@ -0,0 +1,27 @@
> [...]
> +-	chmod 644 $(DESTDIR)$(MANPREFIX)/man1/find-cursor.1
> +diff --git a/find-cursor.1 b/find-cursor.1
> +index 808f2b7..acf9e29 100644
> +--- a/find-cursor.1
> ++++ b/find-cursor.1
> +@@ -1,4 +1,4 @@
> +-.TH FIND-CURSOR 1 find-cursor\-VERSION
> ++.TH FIND-CURSOR 1 find-cursor\-v1.6

Why did you hardcode the version here?
