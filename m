From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] coq_8_15: init at 8.15+rc1
Date: Wed, 08 Dec 2021 22:39:29 +0000
Message-ID: <149673.c989284890@nixpkgs.nixlore.dev>
In-Reply-To: <149673@nixpkgs.nixlore.dev>
References: <149673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149673#issuecomment-989284890
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On macos 10.15:

```
builder for '/nix/store/a3jidc2sz6pw4sqdskjs8dc3a1wl1q11-source.drv' failed with exit code 1; last 10 log lines:
  checkdir error:  cannot create coq-8.15-rc1/test-suite/misc/deps/+?+?
                   Illegal byte sequence
                   unable to process coq-8.15-rc1/test-suite/misc/deps/+?+?/.
  checkdir error:  cannot create coq-8.15-rc1/test-suite/misc/deps/+?+?
                   Illegal byte sequence
                   unable to process coq-8.15-rc1/test-suite/misc/deps/+?+?/+?+?.v.
  checkdir error:  cannot create coq-8.15-rc1/test-suite/misc/deps/+?+?
                   Illegal byte sequence
                   unable to process coq-8.15-rc1/test-suite/misc/deps/+?+?/+?+?.v.
  do not know how to unpack source archive /private/tmp/nix-build-source.drv-0/V8.15+rc1.zip
```
