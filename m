From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_NixOS_23.11_=E2=80=94_Release_Schedule?=
Date: Thu, 19 Oct 2023 22:17:05 +0000
Message-ID: <258640.c1771779365@nixpkgs.nixlore.dev>
In-Reply-To: <258640@nixpkgs.nixlore.dev>
References: <258640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258640#issuecomment-1771779365
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Breaking changes to [Release Critical Packages](https://nixos.github.io/release-wiki/Release-Critical-Packages.html) are now restricted. That means the following packages should not receive any more breaking changes:
- `binutils`
- `gcc`
- `glibc`
- `llvm`
- `systemd`

Note that some breaking changes are still in the staging branch, so the master branch will still receive these changes once they are merged in, but other new breaking changes should be held off until branch-off.
