From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.nbd.server generates broken configuration
Date: Sun, 17 Apr 2022 22:06:27 +0000
Message-ID: <169103.c1100956712@nixpkgs.nixlore.dev>
In-Reply-To: <169103@nixpkgs.nixlore.dev>
References: <169103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169103#issuecomment-1100956712
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For reference, the error looks like this:

```
server # [   10.878108] nbd-server[890]: ** (process:890): WARNING **: 22:04:53.436: Could not parse config file: Config file does not contain the [generic] group!
server # [   10.881222] nbd-server[890]: ** Message: 22:04:53.454: No configured exports; quitting.
```
