From: "ditsuke" <ditsuke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] modern-cpp-kafka: init at 2023.03.07
Date: Wed, 30 Aug 2023 08:28:33 +0000
Message-ID: <251825.c1698723699@nixpkgs.nixlore.dev>
In-Reply-To: <251825@nixpkgs.nixlore.dev>
References: <251825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251825#issuecomment-1698723699
X-GitHub-Login: ditsuke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A few things are still left.
> 
>     * The commit message ( and PR title) is still named "kakfa" instead of "kafka".
> 
> 
> From here it gets pedantic, but we want to keep the commit history in a good quality:
> 
>     * The commit message of the maintainership commit does not fit. You can find other good examples in the history of that file: [`master`/maintainers/maintainer-list.nix (commits)](https://github.com/NixOS/nixpkgs/commits/master/maintainers/maintainer-list.nix)
> 
>     * Therefore, the maintainership commit should be separate from any packages and you can just directly write it into the package commit itself.
> 
> 
> After that it should be good to go.

@nagy split and reworded the maintainer commit, I hope it's good to go now
