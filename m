From: "juboba" <juboba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] phrase-cli: 2.4.4 -> 2.4.10
Date: Sun, 03 Jul 2022 16:25:16 +0000
Message-ID: <176355.c1173130967@nixpkgs.nixlore.dev>
In-Reply-To: <176355@nixpkgs.nixlore.dev>
References: <176355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176355#issuecomment-1173130967
X-GitHub-Login: juboba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks @bobby285271. I tried this:
```
ldflags = [ "-X=github.com/phrase/phrase-cli/cmd.PHRASE_CLIENT_VERSION=${VERSION}" ];
```

But didn't work.
