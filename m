From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-watch: fix darwin build
Date: Sat, 28 Jan 2023 19:36:07 +0000
Message-ID: <213072.c1407470700@nixpkgs.nixlore.dev>
In-Reply-To: <213072@nixpkgs.nixlore.dev>
References: <213072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213072#issuecomment-1407470700
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Then we can apply #209065 (or the well-aged #180931) to get this build on x86_64-darwin.

```bash
$ nix-build -A cargo-watch --argstr system x86_64-darwin
/nix/store/amkzm5iqgdybgygn4isvsf49hkxcq1h8-cargo-watch-8.3.0
```
