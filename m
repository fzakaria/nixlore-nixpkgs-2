From: "cmacrae" <cmacrae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yabai: 3.3.4 -> 3.3.6
Date: Tue, 04 May 2021 17:22:49 +0000
Message-ID: <108861.c832110467@nixpkgs.nixlore.dev>
In-Reply-To: <108861@nixpkgs.nixlore.dev>
References: <108861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108861#issuecomment-832110467
X-GitHub-Login: cmacrae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice, thanks for sharing @aergonaut 👍  
As a general update, for anyone who's wondering what's going on with the upkeep of the yabai package: it uses symbols which aren't available in nixpkgs at the moment, due to the outdated Apple SDK.  

There's a [tracking issue for this](https://github.com/NixOS/nixpkgs/issues/116341) amongst other things related to macOS.  
Some pretty major refactoring has been done in prep for newer SDK support, but there's still a lot of work left. So, until that's done, I'm afraid this package will remain at this point.
