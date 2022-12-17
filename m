From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libnma: bug fix removing path from eap scheme
Date: Sat, 17 Dec 2022 05:55:12 +0000
Message-ID: <205687.c1356058849@nixpkgs.nixlore.dev>
In-Reply-To: <205687@nixpkgs.nixlore.dev>
References: <205687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205687#issuecomment-1356058849
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reproduced the issue, this PR WFM. Same patch is also applied on [Debian unstable](https://salsa.debian.org/utopia-team/libnma/-/commit/5521edacc42fddde0fd77aa45f6dd4e3ca595c59) and [openSUSE TW](https://build.opensuse.org/request/show/1035588), [Fedora 37](https://src.fedoraproject.org/rpms/libnma) is still on 1.10.2. nixpkgs-review happy, x86_64-linux.

Thanks.
