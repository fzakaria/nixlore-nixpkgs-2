From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mellowplayer: 3.6.7 -> 3.6.8
Date: Thu, 21 Jan 2021 18:02:51 +0000
Message-ID: <110071.c764833853@nixpkgs.nixlore.dev>
In-Reply-To: <110071@nixpkgs.nixlore.dev>
References: <110071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110071#issuecomment-764833853
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ryantm it seems that the auto-update thought that this change will rebuild over 1k packages when it's only going to rebuild one package. Not sure why it did that.

```
4064 total rebuild path(s)

1329 package rebuild(s)

1200 x86_64-linux rebuild(s)
1105 i686-linux rebuild(s)
580 x86_64-darwin rebuild(s)
1179 aarch64-linux rebuild(s)
```

I changed the base back to master given it's only rebuilding one package.
