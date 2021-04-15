From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netbsd.man: fix hash
Date: Thu, 15 Apr 2021 11:19:09 +0000
Message-ID: <119524.c820345637@nixpkgs.nixlore.dev>
In-Reply-To: <119524@nixpkgs.nixlore.dev>
References: <119524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119524#issuecomment-820345637
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`csv-export` hash is correct now, but build fails:
```
all ===> /build/cvs-export/share/man/../../sys/rump/share/man
main: line 1: cd: /build/cvs-export/share/man/../../sys/rump/share/man: No such file or directory
*** [all-/build/cvs-export/share/man/../../sys/rump/share/man] Error code 1

make: stopped in /build/cvs-export/share/man
--- all-man4 ---
A failure has been detected in another branch of the parallel make

make[1]: stopped in /build/cvs-export/share/man/man4
*** [all-man4] Error code 2

make: stopped in /build/cvs-export/share/man
--- all-man9 ---
A failure has been detected in another branch of the parallel make

make[1]: stopped in /build/cvs-export/share/man/man9
*** [all-man9] Error code 2

make: stopped in /build/cvs-export/share/man
--- all-man0 ---
../man4/man4.sun2/intro.4
../man4/man4.sun3/intro.4
../man4/man4.vax/intro.4
../man4/man4.x68k/intro.4
grops:<standard input> (<standard input>):1345: duplicate 'x T' command
grops:<standard input> (<standard input>):1346: duplicate 'x res' command
grops:<standard input> (<standard input>):1346: warning: too many arguments on current line
grops:<standard input> (<standard input>):1347: duplicate 'x init' command
grops:<standard input> (<standard input>):5561: duplicate 'x T' command
grops:<standard input> (<standard input>):5562: duplicate 'x res' command
grops:<standard input> (<standard input>):5562: warning: too many arguments on current line
grops:<standard input> (<standard input>):5563: duplicate 'x init' command
grops:<standard input> (<standard input>):7423: duplicate 'x T' command
grops:<standard input> (<standard input>):7424: duplicate 'x res' command
grops:<standard input> (<standard input>):7424: warning: too many arguments on current line
grops:<standard input> (<standard input>):7425: duplicate 'x init' command
grops:<standard input> (<standard input>):9178: duplicate 'x T' command
grops:<standard input> (<standard input>):9179: duplicate 'x res' command
grops:<standard input> (<standard input>):9179: warning: too many arguments on current line
grops:<standard input> (<standard input>):9180: duplicate 'x init' command
grops:<standard input> (<standard input>):10706: duplicate 'x T' command
grops:<standard input> (<standard input>):10707: duplicate 'x res' command
grops:<standard input> (<standard input>):10707: warning: too many arguments on current line
grops:<standard input> (<standard input>):10708: duplicate 'x init' command
grops:<standard input> (<standard input>):11810: duplicate 'x T' command
grops:<standard input> (<standard input>):11811: duplicate 'x res' command
grops:<standard input> (<standard input>):11811: warning: too many arguments on current line
grops:<standard input> (<standard input>):11812: duplicate 'x init' command
grops:<standard input> (<standard input>):13044: duplicate 'x T' command
grops:<standard input> (<standard input>):13045: duplicate 'x res' command
grops:<standard input> (<standard input>):13045: warning: too many arguments on current line
grops:<standard input> (<standard input>):13046: duplicate 'x init' command
grops:<standard input> (<standard input>):14544: duplicate 'x T' command
grops:<standard input> (<standard input>):14545: duplicate 'x res' command
grops:<standard input> (<standard input>):14545: warning: too many arguments on current line
grops:<standard input> (<standard input>):14546: duplicate 'x init' command
grops:<standard input> (<standard input>):16881: duplicate 'x T' command
grops:<standard input> (<standard input>):16882: duplicate 'x res' command
grops:<standard input> (<standard input>):16882: warning: too many arguments on current line
grops:<standard input> (<standard input>):16883: duplicate 'x init' command
grops:<standard input> (<standard input>):18356: duplicate 'x T' command
grops:<standard input> (<standard input>):18357: duplicate 'x res' command
grops:<standard input> (<standard input>):18357: warning: too many arguments on current line
grops:<standard input> (<standard input>):18358: duplicate 'x init' command
grops:<standard input> (<standard input>):19865: duplicate 'x T' command
grops:<standard input> (<standard input>):19866: duplicate 'x res' command
grops:<standard input> (<standard input>):19866: warning: too many arguments on current line
grops:<standard input> (<standard input>):19867: duplicate 'x init' command
grops:<standard input> (<standard input>):23019: duplicate 'x T' command
grops:<standard input> (<standard input>):23020: duplicate 'x res' command
grops:<standard input> (<standard input>):23020: warning: too many arguments on current line
grops:<standard input> (<standard input>):23021: duplicate 'x init' command
grops:<standard input> (<standard input>):25688: duplicate 'x T' command
grops:<standard input> (<standard input>):25689: duplicate 'x res' command
grops:<standard input> (<standard input>):25689: warning: too many arguments on current line
grops:<standard input> (<standard input>):25690: duplicate 'x init' command
grops:<standard input> (<standard input>):26948: duplicate 'x T' command
grops:<standard input> (<standard input>):26949: duplicate 'x res' command
grops:<standard input> (<standard input>):26949: warning: too many arguments on current line
grops:<standard input> (<standard input>):26950: duplicate 'x init' command
grops:<standard input> (<standard input>):28590: duplicate 'x T' command
grops:<standard input> (<standard input>):28591: duplicate 'x res' command
grops:<standard input> (<standard input>):28591: warning: too many arguments on current line
grops:<standard input> (<standard input>):28592: duplicate 'x init' command
grops:<standard input> (<standard input>):29968: duplicate 'x T' command
grops:<standard input> (<standard input>):29969: duplicate 'x res' command
grops:<standard input> (<standard input>):29969: warning: too many arguments on current line
grops:<standard input> (<standard input>):29970: duplicate 'x init' command
grops:<standard input> (<standard input>):32211: duplicate 'x T' command
grops:<standard input> (<standard input>):32212: duplicate 'x res' command
grops:<standard input> (<standard input>):32212: warning: too many arguments on current line
grops:<standard input> (<standard input>):32213: duplicate 'x init' command
grops:<standard input> (<standard input>):33412: duplicate 'x T' command
grops:<standard input> (<standard input>):33413: duplicate 'x res' command
grops:<standard input> (<standard input>):33413: warning: too many arguments on current line
grops:<standard input> (<standard input>):33414: duplicate 'x init' command
grops:<standard input> (<standard input>):34934: duplicate 'x T' command
grops:<standard input> (<standard input>):34935: duplicate 'x res' command
grops:<standard input> (<standard input>):34935: warning: too many arguments on current line
grops:<standard input> (<standard input>):34936: duplicate 'x init' command
grops:<standard input> (<standard input>):38067: duplicate 'x T' command
grops:<standard input> (<standard input>):38068: duplicate 'x res' command
grops:<standard input> (<standard input>):38068: warning: too many arguments on current line
grops:<standard input> (<standard input>):38069: duplicate 'x init' command
grops:<standard input> (<standard input>):39962: duplicate 'x T' command
grops:<standard input> (<standard input>):39963: duplicate 'x res' command
grops:<standard input> (<standard input>):39963: warning: too many arguments on current line
grops:<standard input> (<standard input>):39964: duplicate 'x init' command
grops:<standard input> (<standard input>):41275: duplicate 'x T' command
grops:<standard input> (<standard input>):41276: duplicate 'x res' command
grops:<standard input> (<standard input>):41276: warning: too many arguments on current line
grops:<standard input> (<standard input>):41277: duplicate 'x init' command
grops:<standard input> (<standard input>):42913: duplicate 'x T' command
grops:<standard input> (<standard input>):42914: duplicate 'x res' command
grops:<standard input> (<standard input>):42914: warning: too many arguments on current line
grops:<standard input> (<standard input>):42915: duplicate 'x init' command
grops:<standard input> (<standard input>):45037: duplicate 'x T' command
grops:<standard input> (<standard input>):45038: duplicate 'x res' command
grops:<standard input> (<standard input>):45038: warning: too many arguments on current line
grops:<standard input> (<standard input>):45039: duplicate 'x init' command
grops:<standard input> (<standard input>):46460: warning: no final 'x stop' command
../man5/intro.5
grops:<standard input> (<standard input>):138: warning: no final 'x stop' command
../man6/intro.6
grops:<standard input> (<standard input>):139: warning: no final 'x stop' command
../man7/intro.7
grops:<standard input> (<standard input>):646: warning: no final 'x stop' command
../man8/intro.8
grops:<standard input> (<standard input>):435: warning: no final 'x stop' command
../man9/intro.9
mdoc warning: .Nx: Unknown NetBSD version 'audio' (#435)
grops:<standard input> (<standard input>):4101: warning: no final 'x stop' command
A failure has been detected in another branch of the parallel make

make[1]: stopped in /build/cvs-export/share/man/man0
*** [all-man0] Error code 2

make: stopped in /build/cvs-export/share/man
4 errors
```
