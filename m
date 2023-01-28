From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] llvmPackages_15: init at `15.0.7`
Date: Sat, 28 Jan 2023 06:53:59 +0000
Message-ID: <194634.c1407312801@nixpkgs.nixlore.dev>
In-Reply-To: <194634@nixpkgs.nixlore.dev>
References: <194634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194634#issuecomment-1407312801
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also built Zig 0.10.1 on top of f80ac848e3d6f0c12c52758c0f25c10c97ca3b62 with the two PRs applied:

```
$ nix-build -A zig
/nix/store/g9kixfg3cy0nxpv19z8b4i8dbn8zbsxb-zig-0.10.1
```

@rrbutani Thank you for your hard work!
