From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teleport: 6.2.7 -> 6.2.8
Date: Sun, 25 Jul 2021 23:06:23 +0000
Message-ID: <131505.c886271008@nixpkgs.nixlore.dev>
In-Reply-To: <131505@nixpkgs.nixlore.dev>
References: <131505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131505#issuecomment-886271008
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds & runs on nixos x86_64.

On macos 10.15 many tests fail with e.g.

```
"mkdir /var/empty/.tsh: permission denied"
```

Which is odd because I would have thought this would be dealt with by the

```
export HOME=$(mktemp -d)
```
