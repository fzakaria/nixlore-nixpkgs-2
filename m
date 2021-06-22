From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_python3Packages.wxPython=5F4=5F0,_python3Packag?= =?utf-8?q?es.wxPython=5F4=5F1:_add_numpy=E2=80=A6?=
Date: Tue, 22 Jun 2021 08:53:41 +0000
Message-ID: <127768.c865761538@nixpkgs.nixlore.dev>
In-Reply-To: <127768@nixpkgs.nixlore.dev>
References: <127768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127768#issuecomment-865761538
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We can remove numpy from:
> 
>     * https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/science/robotics/mavproxy/default.nix#L20
> 
>     * https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/misc/printrun/default.nix#L17

Why?

Printrun for example has an explicit dependency on numpy: https://github.com/kliment/Printrun/blob/master/requirements.txt
