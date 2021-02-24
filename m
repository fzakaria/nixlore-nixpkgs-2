From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] thunderbird, thunderbird-bin: 78.7.1 -> 78.8.0 [High security fixes]
Date: Wed, 24 Feb 2021 13:43:06 +0000
Message-ID: <114239.c785084060@nixpkgs.nixlore.dev>
In-Reply-To: <114239@nixpkgs.nixlore.dev>
References: <114239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114239#issuecomment-785084060
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114239` at 224c4066 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- thunderbird <https://gist.github.com/d6d7a09ac1e840a1371ee89c57e20ba6> (thunderbird-78)

  1 package built:

- thunderbird-bin <https://gist.github.com/247ab777f9c150f76200ce0de2164d87> (thunderbird-bin-78)

  2 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/networking/mailreaders/thunderbird/default.nix:153:5:
```
    |
153 |     ./no-buildconfig.patch
    |     ^
```
- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/applications/networking/mailreaders/thunderbird/default.nix:10:3:
```
   |
10 | , fetchpatch
   |   ^
```
