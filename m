From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dockerTools.streamLayeredImage: add fakeRootCommands option
Date: Thu, 18 Mar 2021 16:25:46 +0000
Message-ID: <116749.c802069484@nixpkgs.nixlore.dev>
In-Reply-To: <116749@nixpkgs.nixlore.dev>
References: <116749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116749#issuecomment-802069484
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interestingly, this [*may*](https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=766649) still work on macOS, which apparently has `fakeroot` support too, so it may still [work on darwin](https://github.com/NixOS/nixpkgs/pull/115083) (incl [why](https://github.com/NixOS/nixpkgs/pull/115083#issuecomment-790668250)). Ping @osener
