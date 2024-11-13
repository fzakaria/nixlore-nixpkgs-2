From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_When_I_try_to_open_xxxfile._ipynb_in_pycharm_=EF=BC=8C_I_ge?= =?utf-8?q?t_the_error_=E2=80=9CJCEF_is_not_supported_in_this_env...?= =?utf-8?q?=E2=80=9D?=
Date: Wed, 13 Nov 2024 05:53:54 +0000
Message-ID: <109347.c2472459739@nixpkgs.nixlore.dev>
In-Reply-To: <109347@nixpkgs.nixlore.dev>
References: <109347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109347#issuecomment-2472459739
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing per @niknetniko:
> While the versions do become incompatible sometimes when the IDEs are bumped, since https://github.com/NixOS/nixpkgs/pull/309447 was merged, everything works for me.

@kravemir, if you want this on 24.05, I encourage you to [read "Changes acceptable for releases" in CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#changes-acceptable-for-releases) (mostly making sure that no breaking changes occurred in that version bump), and then [manually backport](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#manually-backporting-changes) that commit to `release-24.05`.
