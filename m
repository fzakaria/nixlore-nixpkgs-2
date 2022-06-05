From: "juboba" <juboba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] phrase-cli: 2.4.4 -> 2.4.10
Date: Sun, 05 Jun 2022 11:07:57 +0000
Message-ID: <176355.c1146784813@nixpkgs.nixlore.dev>
In-Reply-To: <176355@nixpkgs.nixlore.dev>
References: <176355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176355#issuecomment-1146784813
X-GitHub-Login: juboba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When running `phrase version` I get that the development version is being used:
```
You're running a development version (DEV) of the Phrase client! Latest version is 2.4.10.
```
 I don't know much about Go, but tried adding `ldflags = [ "-X=main.version=${version}" ];` and `ldflags = [ "-s" "-w" "-X=main.version=${version}" ];` but none worked.
If you know how to solve this I would really appreciate it 😃
