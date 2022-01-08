From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: replace some URLs with https variants + fix homepage redirects
Date: Sat, 08 Jan 2022 17:20:01 +0000
Message-ID: <153746.c1008069751@nixpkgs.nixlore.dev>
In-Reply-To: <153746@nixpkgs.nixlore.dev>
References: <153746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153746#issuecomment-1008069751
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For all Lua modules the nix file is generated from LuaRocks informations. So for example here: [luarocks.org/modules/jorj/cyrussasl](https://luarocks.org/modules/jorj/cyrussasl) the repo URL is using http which is taken from the rockspec file of the upstream project. No use changing it here, it will be changed back the next time the file is generated.
> 
> The same should be true for `node-packages.nix`

If the replacement script was used that is unfortunate but there is no point in fixing it manually back.
