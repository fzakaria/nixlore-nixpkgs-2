From: "KoviRobi" <KoviRobi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixos/users-groups:_Use_user_name_not_attribute?= =?utf-8?q?_name_for_/etc/profiles/=E2=80=A6?=
Date: Mon, 06 Jul 2020 12:33:37 +0000
Message-ID: <89951.c654206599@nixpkgs.nixlore.dev>
In-Reply-To: <89951@nixpkgs.nixlore.dev>
References: <89951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89951#issuecomment-654206599
X-GitHub-Login: KoviRobi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I marked this as draft because I noticed
```
Use of uninitialized value in numeric comparison (<=>) at /nix/store/w5s7s1nnzsmzdqh06abysffrj2m0nrwf-update-users-groups.pl line 253.
Use of uninitialized value in numeric comparison (<=>) at /nix/store/w5s7s1nnzsmzdqh06abysffrj2m0nrwf-update-users-groups.pl line 253.
Use of uninitialized value in numeric comparison (<=>) at /nix/store/w5s7s1nnzsmzdqh06abysffrj2m0nrwf-update-users-groups.pl line 253.
Use of uninitialized value in numeric comparison (<=>) at /nix/store/w5s7s1nnzsmzdqh06abysffrj2m0nrwf-update-users-groups.pl line 253.
Use of uninitialized value in numeric comparison (<=>) at /nix/store/w5s7s1nnzsmzdqh06abysffrj2m0nrwf-update-users-groups.pl line 253.
Use of uninitialized value in numeric comparison (<=>) at /nix/store/w5s7s1nnzsmzdqh06abysffrj2m0nrwf-update-users-groups.pl line 253.
Use of uninitialized value in numeric comparison (<=>) at /nix/store/w5s7s1nnzsmzdqh06abysffrj2m0nrwf-update-users-groups.pl line 253.
Use of uninitialized value in join or string at /nix/store/w5s7s1nnzsmzdqh06abysffrj2m0nrwf-update-users-groups.pl line 252.
```
in my PC's update, which is on 0f5ce2fac0c726036ca69a5524c59a49e2973dd4, I'll see if updating it changes anything.
