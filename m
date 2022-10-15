From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gocd-server, gocd-agent: 19.3.0 -> 22.2.0
Date: Sat, 15 Oct 2022 00:16:45 +0000
Message-ID: <196060.c1279607538@nixpkgs.nixlore.dev>
In-Reply-To: <196060@nixpkgs.nixlore.dev>
References: <196060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196060#issuecomment-1279607538
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixosTests.gocd-server` appears already-broken:
```
gocd-server-start[817]: Running GoCD requires Java version >= VERSION_1_8 and <= 12. You are currently running with Java version 13. GoCD will now exit!
```
Without this I have no idea what I can do to test this package.
