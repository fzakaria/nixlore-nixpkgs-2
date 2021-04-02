From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.certbot: 1.12.0 -> 1.13.0
Date: Fri, 02 Apr 2021 17:57:12 +0000
Message-ID: <117734.c812641478@nixpkgs.nixlore.dev>
In-Reply-To: <117734@nixpkgs.nixlore.dev>
References: <117734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117734#issuecomment-812641478
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`simp_le` fails for me, linux x86_64:

```
builder for '/nix/store/b8lj5w9x3ww1r6lzvq7zacz9r5vvx77j-simp_le-client-0.17.0.drv' failed with exit code 1; last 10 log lines:
  installing
  Executing pipInstallPhase
  /build/simp_le-client-0.17.0/dist /build/simp_le-client-0.17.0
  Processing ./simp_le_client-0.17.0-py3-none-any.whl
  Requirement already satisfied: cryptography in /nix/store/g8x7nyna8kqx2jy9x9j05b66gpj8na0y-python3.8-cryptography-3.4.6/lib/python3.8/site-packages (from simp-le-client==0.17.0) (3.4.6)
  Requirement already satisfied: josepy in /nix/store/fv19b5y1nbirkfb7al82fvhj61baawhd-python3.8-josepy-1.7.0/lib/python3.8/site-packages (from simp-le-client==0.17.0) (1.7.0)
  Requirement already satisfied: pyOpenSSL in /nix/store/mfdfr6q8zzkbcrpqax8rdhpgrdkbs10a-python3.8-pyopenssl-20.0.1/lib/python3.8/site-packages (from simp-le-client==0.17.0) (20.0.1)
  Requirement already satisfied: acme>=1.0.0 in /nix/store/fdxl7q5x1ddh5fagqjyz5mjd2vw31slb-python3.8-acme-1.13.0/lib/python3.8/site-packages (from simp-le-client==0.17.0) (1.13.0)
  ERROR: Could not find a version that satisfies the requirement mock (from simp-le-client)
  ERROR: No matching distribution found for mock
```
