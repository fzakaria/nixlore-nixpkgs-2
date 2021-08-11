From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gusb: 0.3.5 -> 0.3.7
Date: Wed, 11 Aug 2021 17:42:14 +0000
Message-ID: <133521.c897022116@nixpkgs.nixlore.dev>
In-Reply-To: <133521@nixpkgs.nixlore.dev>
References: <133521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133521#issuecomment-897022116
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`fprintd-tod` doesn't seem related:

```
Dependency libfprint-2 found: NO found 1.90.7+git20210222+tod1 but need: '>=1.92.0'
Did not find CMake 'cmake'
Found CMake: NO
Run-time dependency libfprint-2 found: NO

meson.build:84:0: ERROR: Invalid version of dependency, need 'libfprint-2' ['>=1.92.0'] found '1.90.7+git20210222+tod1'.
```

Seems like that was introduced in #131762.
