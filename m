From: "sweber83" <sweber83@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zigbee2mqtt: clean up & update script improvements
Date: Sun, 05 Dec 2021 16:00:04 +0000
Message-ID: <147792.c986255624@nixpkgs.nixlore.dev>
In-Reply-To: <147792@nixpkgs.nixlore.dev>
References: <147792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147792#issuecomment-986255624
X-GitHub-Login: sweber83
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I went ahead and started with your changes here, and applied the commit, which adds the build step on top.
Now I get a new (to me) error.
This time it's from `update-source-version`.
The message reads 
```
error: undefined variable 'outPath'

       at «string»:1:86:

            1| with (let tree = import ./.; in if builtins.isFunction tree then tree {} else tree); outPath
             |                                                                                      ^
```
