From: "illotum" <illotum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] erlang: cross compile support
Date: Wed, 27 Mar 2024 17:17:58 +0000
Message-ID: <222407.c2023351079@nixpkgs.nixlore.dev>
In-Reply-To: <222407@nixpkgs.nixlore.dev>
References: <222407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222407#issuecomment-2023351079
X-GitHub-Login: illotum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building on mac yields:

```
… while evaluating attribute 'buildInputs' of derivation 'erlang-25.3-aarch64-unknown-linux-gnu'
/.../
error: Package ‘libcap-2.67’ in /nix/store/v5qkgmj239gi06priqj1nfildgp4743v-source/pkgs/os-specific/linux/libcap/default.nix:61 is not available on the requested hostPlatform:
         hostPlatform.config = "aarch64-apple-darwin"
/.../
```

LMK If I can help with further testing.
