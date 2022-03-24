From: "jyooru" <jyooru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obsidian: Add obsidian:// scheme handler
Date: Thu, 24 Mar 2022 03:54:23 +0000
Message-ID: <163701.r919679396@nixpkgs.nixlore.dev>
In-Reply-To: <163701@nixpkgs.nixlore.dev>
References: <163701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163701#pullrequestreview-919679396
X-GitHub-Login: jyooru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested [all available actions](https://demo-obsidian.owenyoung.com/Advanced%20topics/Using%20obsidian%20URI/#available-actions) work

```sh
xdg-open "obsidian://open?vault=notes"
xdg-open "obsidian://search?vault=notes&query=test"
xdg-open "obsidian://new?vault=notes&name=test&content=test%20content"
```

Reviewed-by: jyooru <jyooru@users.noreply.github.com>
