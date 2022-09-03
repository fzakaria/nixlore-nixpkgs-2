From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.transitions: 0.8.11 -> 0.9.0
Date: Sat, 03 Sep 2022 18:49:41 +0000
Message-ID: <189575.c1236181154@nixpkgs.nixlore.dev>
In-Reply-To: <189575@nixpkgs.nixlore.dev>
References: <189575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189575#issuecomment-1236181154
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This causes `amqtt` to fail.
```
> ERROR: Could not find a version that satisfies the requirement transitions<0.9.0,>=0.8.0 (from amqtt) (from versions: none)
> ERROR: No matching distribution found for transitions<0.9.0,>=0.8.0
```
