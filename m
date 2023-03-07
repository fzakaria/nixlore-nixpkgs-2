From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bazel_6: 6.0.0 -> 6.1.0
Date: Tue, 07 Mar 2023 22:12:57 +0000
Message-ID: <220005.c1458945605@nixpkgs.nixlore.dev>
In-Reply-To: <220005@nixpkgs.nixlore.dev>
References: <220005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220005#issuecomment-1458945605
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The failure itself looks different from what I remember though:

```
xcode-select: error: no developer tools were found at '/Applications/Xcode.app', and no install could be requested (perhaps no UI is present), please install manually from 'developer.apple.com'.
```

that's strange since we set `BAZEL_USE_CPP_ONLY_TOOLCHAIN=1`.
