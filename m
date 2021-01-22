From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: move "unstable" from version to pname
Date: Fri, 22 Jan 2021 21:06:57 +0000
Message-ID: <110442.c765684223@nixpkgs.nixlore.dev>
In-Reply-To: <110442@nixpkgs.nixlore.dev>
References: <110442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110442#issuecomment-765684223
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI: There are already 120 packages following this convention.

```
[davidak@gaming:~/code/nixpkgs]$ egrep -R "pname.+=.+unstable" pkgs/ | wc -l
120
```

After this change it's 479 (unstable packages).
