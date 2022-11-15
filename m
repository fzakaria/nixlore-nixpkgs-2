From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Importing emojis into Mastodon using tootctl not working due missing dependency
Date: Tue, 15 Nov 2022 12:54:30 +0000
Message-ID: <201294.c1315270244@nixpkgs.nixlore.dev>
In-Reply-To: <201294@nixpkgs.nixlore.dev>
References: <201294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201294#issuecomment-1315270244
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Patch working:
```
 sudo su - mastodon -s /bin/sh -c "mastodon-env tootctl emoji import /tmp/emoji.tar.gz --category test"


Imported 1, skipped 0, failed to import 0
```

@erictapen will you add this fix to PR Mastodon update? Or make a new PR?
