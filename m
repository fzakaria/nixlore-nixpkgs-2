From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel-remote: 1.0.0 -> 2.0.1
Date: Thu, 08 Oct 2020 16:57:06 +0000
Message-ID: <98983.c705698624@nixpkgs.nixlore.dev>
In-Reply-To: <98983@nixpkgs.nixlore.dev>
References: <98983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98983#issuecomment-705698624
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The linux build has a wrong hash:

```
hash mismatch in fixed-output derivation '/nix/store/xf6vs1qd0m2yklhi4l7085y1xkx9zjzr-bazel-remote-1.2.0-deps.tar.gz':
  wanted: sha256:1b6252cz26qwc5nvd34ld3fr908bz55w136x9y27yx39z5ynnbb8
  got:    sha256:0063gdrjirh7jjrnj3sannwf5134sq40l3qk3ffa29l0ka5m5qmj
cannot build derivation '/nix/store/0w717cm8cd1s2fdp28z0lkpgbarc2ryv-bazel-remote-1.2.0.drv': 1 dependencies couldn't be built
```
