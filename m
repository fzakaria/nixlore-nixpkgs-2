From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qt6.qtbase depends on Python3
Date: Sun, 16 Apr 2023 02:03:59 +0000
Message-ID: <226312.c1510021654@nixpkgs.nixlore.dev>
In-Reply-To: <226312@nixpkgs.nixlore.dev>
References: <226312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226312#issuecomment-1510021654
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Put these files in $dev output? Add a $bin output, like qt5.qtbase?

This is how it was done. But moving them properly requires extensive patching of the qt build system which is not worth the effort. But as these two particular files might not be actually needed by packages in nixpkgs, we do can try moving them, same for the upcoming qt 6.5.0.
