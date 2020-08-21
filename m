From: "prehonor" <prehonor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Not_access_local_directory_(such_as_'/home/user/...')_in_th?= =?utf-8?q?e_runHook_such_as_=E2=80=9CpatchPhase=E2=80=9D=EF=BC=8C?= =?utf-8?q?=E2=80=9CinstallPhase=E2=80=9D_..._=3F?=
Date: Fri, 21 Aug 2020 07:26:27 +0000
Message-ID: <95656.c678089288@nixpkgs.nixlore.dev>
In-Reply-To: <95656@nixpkgs.nixlore.dev>
References: <95656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95656#issuecomment-678089288
X-GitHub-Login: prehonor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You would have to use something like `$HOME`, which wont get evaluated until runtime.

The value of "$HOME" is "/homeless-shelter" ,
![image](https://user-images.githubusercontent.com/10784632/90864084-a3d49500-e3c2-11ea-84f1-b45831677146.png)
