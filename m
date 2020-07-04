From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Staging next
Date: Sat, 04 Jul 2020 17:36:16 +0000
Message-ID: <91090.c653792543@nixpkgs.nixlore.dev>
In-Reply-To: <91090@nixpkgs.nixlore.dev>
References: <91090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91090#issuecomment-653792543
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Default `mono` [regressed](https://hydra.nixos.org/build/123524349), but I don't understand it (say, spot any possibly related change).  It seems like some confusion in directory names:
```
...
AOT profiler data written to './../../class/lib/build-linux/csc.corlib.dll.aotprofile'
...
Cannot open assembly ',profile=./../../class/lib/build/csc.corlib.dll.aotprofile': No such file or directory.
```
/cc maintainers: @thoughtpolice @obadz @vrthra.
