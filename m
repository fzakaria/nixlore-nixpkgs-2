From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diffoscope: 187 -> 188
Date: Fri, 22 Oct 2021 16:56:03 +0000
Message-ID: <142578.rc734704605@nixpkgs.nixlore.dev>
In-Reply-To: <142578.rc734694714@nixpkgs.nixlore.dev>
References: <142578@nixpkgs.nixlore.dev> <142578.rc734694714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142578#discussion_r734704605
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/diffoscope/default.nix b/pkgs/tools/misc/diffoscope/default.nix
> @@ -9,11 +9,11 @@
>  # Note: when upgrading this package, please run the list-missing-tools.sh script as described below!

```
$ git checkout master
Already on 'master'
Your branch is up to date with 'origin/master'.
$ ./pkgs/tools/misc/diffoscope/list-missing-tools.sh
docx2txt
dumpimage
dumppdf
dumpxsb
enjarify
lipo
ocamlobjinfo
oggDump
otool
procyon
$ git checkout baloo/diffoscope/188
Switched to branch 'baloo/diffoscope/188'
$ ./pkgs/tools/misc/diffoscope/list-missing-tools.sh
docx2txt
dumpimage
dumppdf
dumpxsb
enjarify
lipo
ocamlobjinfo
oggDump
otool
procyon
```

Yes this is what I mean
