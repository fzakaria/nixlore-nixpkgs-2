From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whirlpool-gui: remove
Date: Fri, 11 Feb 2022 11:24:06 +0000
Message-ID: <158581.c1036104664@nixpkgs.nixlore.dev>
In-Reply-To: <158581@nixpkgs.nixlore.dev>
References: <158581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158581#issuecomment-1036104664
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks.
Aren't you missing the alias for `whirlpool-gui` itself?

```nix
whirlpool-gui = throw "whirlpool-gui has been removed as it depended on an insecure version of Electron."; # added 2022-02-08
```
