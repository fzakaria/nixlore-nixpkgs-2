From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] factorio{,-headless}-experimental: 0.18.29 -> 0.18.30
Date: Mon, 08 Jun 2020 13:25:15 +0000
Message-ID: <89467.c640601118@nixpkgs.nixlore.dev>
In-Reply-To: <89467@nixpkgs.nixlore.dev>
References: <89467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89467#issuecomment-640601118
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@priegger Builds fine, but when I run the experimental demo and start a tutorial, I get this error:

```
  34.203 Error AppManager.cpp:640: Error while running reload_script: filesystem error: copy_file "/nix/store/a78qwkia1dr8h2akq7lsijnw9dy665h1-factorio-demo-0.18.30/share/factorio/data/base/campaigns/tutorial/lualib/new-hope-util.lua" to "/home/justin/.factorio/temp/currently-playing/new-hope-util.lua" failed: Permission denied [/nix/store/a78qwkia1dr8h2akq7lsijnw9dy665h1-factorio-demo-0.18.30/share/factorio/data/base/campaigns/tutorial/lualib/new-hope-util.lua] [/home/justin/.factorio/temp/currently-playing/new-hope-util.lua]
```

I guess this is due to state in my home directory, but could you verify that you can start a tutorial in the demo? If yes I'll approve the PR, wouldn't need to to test it myself in this case.
