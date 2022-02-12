From: "brandonweeks" <brandonweeks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whirlpool-gui: remove
Date: Sat, 12 Feb 2022 09:09:59 +0000
Message-ID: <158581.c1037078744@nixpkgs.nixlore.dev>
In-Reply-To: <158581@nixpkgs.nixlore.dev>
References: <158581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158581#issuecomment-1037078744
X-GitHub-Login: brandonweeks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks. Aren't you missing the alias for `whirlpool-gui` itself?
> 
> ```nix
> whirlpool-gui = throw "whirlpool-gui has been removed as it depended on an insecure version of Electron."; # added 2022-02-08
> ```

Indeed I am, thank you, must have got dropped in the rebase. Sorry about that.
