From: "TheBrainScrambler" <TheBrainScrambler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xash3d: init at unstable-2023-06-13
Date: Fri, 01 Sep 2023 09:52:39 +0000
Message-ID: <238392.rc1312825379@nixpkgs.nixlore.dev>
In-Reply-To: <238392.rc1312340205@nixpkgs.nixlore.dev>
References: <238392@nixpkgs.nixlore.dev> <238392.rc1312340205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238392#discussion_r1312825379
X-GitHub-Login: TheBrainScrambler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/xash3d/change-zip-date.patch b/pkgs/games/xash3d/change-zip-date.patch
> @@ -0,0 +1,17 @@
> [...]
> +index 6e903ba7..d47f1754 100644
> +--- a/scripts/waifulib/zip.py
> ++++ b/scripts/waifulib/zip.py
> +@@ -25,7 +25,11 @@ class ziparchive(Task.Task):
> + 				arcfile = src.path_from(self.relative_to)
> +
> + 				Logs.debug('%s: %s <- %s as %s', self.__class__.__name__, outfile, infile, arcfile)
> +-				zf.write(infile, arcfile)

I don't understand. Plus this patch comes from you [here](https://gist.github.com/chayleaf/a8ad389e520e58b885779e051450707e) :p
