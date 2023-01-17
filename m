From: "Gabriella439" <Gabriella439@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Run `nixosTests` on darwin
Date: Tue, 17 Jan 2023 16:01:56 +0000
Message-ID: <193336.c1385649933@nixpkgs.nixlore.dev>
In-Reply-To: <193336@nixpkgs.nixlore.dev>
References: <193336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193336#issuecomment-1385649933
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh yeah, I had to also add this to my `nix.conf`:

```
extra-system-features = hvf
```
