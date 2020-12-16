From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3.8-pyOpenSSL-20.0.0 (and thus `azure-cli`)fails to build on nixos-unstable-small
Date: Wed, 16 Dec 2020 06:42:21 +0000
Message-ID: <106863.c745801531@nixpkgs.nixlore.dev>
In-Reply-To: <106863@nixpkgs.nixlore.dev>
References: <106863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106863#issuecomment-745801531
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ah yes, now I remember:
```
ERROR: Could not find a version that satisfies the requirement cryptography<3.0.0,>=2.3.1 (from azure-cli)
ERROR: No matching distribution found for cryptography<3.0.0,>=2.3.1
```
