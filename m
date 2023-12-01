From: "tx00100xt" <tx00100xt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] serioussam: init at 1.10.6b
Date: Fri, 01 Dec 2023 18:45:22 +0000
Message-ID: <249156.c1836607034@nixpkgs.nixlore.dev>
In-Reply-To: <249156@nixpkgs.nixlore.dev>
References: <249156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249156#issuecomment-1836607034
X-GitHub-Login: tx00100xt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> so with only the gro files, the Levels and the Help directories. The game automatically generates the other resources.
>
It will work - yes.
But in the Scripts directory there are additional settings for the game, and in the Controls directory there are presets for keyboard settings. Without them there are simply fewer opportunities. In principle, there will only be a basic set, which is in 1_00c.gro

In principle, if the user does not need to run dedicated game servers, does not need demos, does not need some values from the date directory (game version) and other little things, then he can limit himself to the gro files and the levels directory.
