From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] captive-browser: fix empty string in interface args
Date: Sun, 22 Aug 2021 17:40:05 +0000
Message-ID: <132347.c903304305@nixpkgs.nixlore.dev>
In-Reply-To: <132347@nixpkgs.nixlore.dev>
References: <132347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132347#issuecomment-903304305
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm before this `captive-browser` fails to run (with networkd)

```
2021/08/22 19:20:46 Obtaining DHCP DNS server...
Error: Device '' not found.
2021/08/22 19:20:47 Failed to execute dhcp-dns: exit status 1
```

With this PR, this gets fixed.
