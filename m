From: "c0deaddict" <c0deaddict@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erlangR22 and R23: upgrade wxGTK to 3.1
Date: Mon, 20 Jul 2020 11:40:30 +0000
Message-ID: <93522.c660975970@nixpkgs.nixlore.dev>
In-Reply-To: <93522@nixpkgs.nixlore.dev>
References: <93522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93522#issuecomment-660975970
X-GitHub-Login: c0deaddict
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
wx             : wxWidgets was not compiled with --enable-compat28, wx will NOT be useable
Can not link the wx driver, wx will NOT be useable
```

Also noticed that wxGTK30 is build with gstreamer 1.x now, so this whole PR is not needed.
