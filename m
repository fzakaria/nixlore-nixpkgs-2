From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: aarch64-darwin boost159 - fail to build
Date: Thu, 14 Oct 2021 07:51:44 +0000
Message-ID: <136643.c943104120@nixpkgs.nixlore.dev>
In-Reply-To: <136643@nixpkgs.nixlore.dev>
References: <136643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136643#issuecomment-943104120
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there any way to check this?

For example:

```
nix-shell -p bash --run "uname -m"
```

If it prints `arm64` you are on aarch64-darwin, if it prints `x86_64` you are on x86_64-darwin.
