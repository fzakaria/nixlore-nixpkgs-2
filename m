From: "WhiteBlackGoose" <WhiteBlackGoose@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] .NET Global Tools
Date: Thu, 08 Jun 2023 19:42:19 +0000
Message-ID: <235041.c1583230234@nixpkgs.nixlore.dev>
In-Reply-To: <235041@nixpkgs.nixlore.dev>
References: <235041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235041#issuecomment-1583230234
X-GitHub-Login: WhiteBlackGoose
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> To me, it looks kind of similar to pythonPackages.* or jetbrains.* . All this tools are dependent on a particular technology (dotnet-sdk), and can be distinguished by this property.

Note that unlike the mentioned tech, you may need particular major .net sdk version (e. g. 7 or 8), or multiple together. I'm not entirely sure how it all should be wired up
