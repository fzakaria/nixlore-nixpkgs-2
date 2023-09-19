From: "jsoo1" <jsoo1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Please restore versioned ArangoDB package(s)
Date: Tue, 19 Sep 2023 12:39:34 +0000
Message-ID: <254866.c1725433851@nixpkgs.nixlore.dev>
In-Reply-To: <254866@nixpkgs.nixlore.dev>
References: <254866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/254866#issuecomment-1725433851
X-GitHub-Login: jsoo1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @jsoo1 I created my own version at https://github.com/pvgoran/nixpkgs/commits/arango-versioned , please review and use these changes if you are OK with them.
> 
> 
> 
> The `updateScript` stuff gave me some doubts. The standard updaters (such as `gitUpdater`) update to a latest version, even if it's a next major or minor version. However, such update would make a versioned attribute like `arangodb_3_10` point to a wrong version (such as 3.11.x), and a maintainer would have to notice such change and make necessary corrections. The update script that I put together only updates within the given major.minor.* versions (for example, from 3.10.5.2 to 3.10.10). This way, a maintainer would need to monitor the upstream for new minor versions and add them (semi-)manually, but this doesn't sound that bad to me.
> 
> 

Great catch on the updateScript! I'll check it out and apply your changes.
