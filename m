From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssh-audit: 1.7.0 -> 2.2.0
Date: Wed, 05 Aug 2020 06:34:33 +0000
Message-ID: <94694.c669008956@nixpkgs.nixlore.dev>
In-Reply-To: <94694@nixpkgs.nixlore.dev>
References: <94694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94694#issuecomment-669008956
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Check audit ssh-server worked. Audit client configuration - not worked:
```
ssh-audit --port 8022 --client-audit --timeout=300
# general
(gen) banner: SSH-2.0-OpenSSH_8.0
(gen) software: OpenSSH 8.0

[exception] error reading packet (empty)

```
