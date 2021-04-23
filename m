From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] freeimage: Unbundle dependencies, fix aarch64 support, and other fixes
Date: Fri, 23 Apr 2021 03:49:35 +0000
Message-ID: <92708.c825366051@nixpkgs.nixlore.dev>
In-Reply-To: <92708@nixpkgs.nixlore.dev>
References: <92708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92708#issuecomment-825366051
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, tested all commits in the PR:
| commit | error |
| --- | --- |
| 90736ab6c29963d5f18894228c6dc5b4fb6db0bc | jxrlib incompatible |
| a3739ba6645bbb73050aac64e600a65f8dd6c4b4 | jxrlib incompatible |
| f6f2092eaacf2b4e99ca4ce867b91890d584c730 | jxrlib incompatible |
| 50d6e41c3d2c3400518df85f5e7372e6f6e1f2c9 | jxrlib incompatible |
| 61f6e58aaba42430f707f1bafb3fc0e1c48eb175 | big sur issue |
| d88ca144d5027134caa0e6302c8cbc03ce018ae3 | big sur issue |
| d822b8dab3e13927affea71c6a2eae7f973e7c45 | big sur issue |
| 19ab108e0d03e4d041e70c1e9a5da29d1feac525 | big sur issue |
| 3b612aeaa733b9b659152a90609878a2da7406c6 | big sur issue |
| eeb6728b0374e31df45b9728e7600794a5b2f99e | big sur issue |
| b152b39c1f4acae404b4959767af604d1a8336c5 | probably big sur issue |
| cb76d0d4803f606c9092c40e4ace17d29ec1909a | 404 |
| 33bd7b8e2f43ffee2b903ebd6069d7b15ec485de | 404 |
| 796083ce711059762d9b01feb7a262b9a233b775 | 404 |
| 72fd3e310bdd1d48cd3ed3e75ca4cb2ec9269744 | 404 |
| bbd45ed9d1df28588788aadeb9aa15c6355abeea | 404 |
| 364de14d30ee140e626f03789ffaade579bb9dc7 | 404 |
| c8af9e83d46d47c8ce1c2daa04e83deec52ac314 | chmod |
| 8ee3e74e74f6273199d1ab681fe8f8584bfd9ac5 | install |
| 9b2628a15e129cefe235dc3bf363a1bdb5ed18fe | install |
| 6f83ffd72302045cfd67a1e3408931396e6bde38 | install |
| 27e05af4e9b2f458f0a43bc034aa31ee8d465830 | install |
| 9de653e0d9d67031f797e0c1ded1587b129454aa | install |
| be94ded77feb048e181d3cda4abddee66fd3d63d | install |
