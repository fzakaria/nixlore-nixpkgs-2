From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] SDL2_mixer: add "dev" output
Date: Tue, 20 Sep 2022 08:34:21 +0000
Message-ID: <191779.c1252021853@nixpkgs.nixlore.dev>
In-Reply-To: <191779@nixpkgs.nixlore.dev>
References: <191779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191779#issuecomment-1252021853
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Was not able to reproduce any of the failures. 
> I wonder if it was something transient (like out-of-space problems).

Packages as `worldofgoo` shouldn't error at all because cannot be built.
Irrelevant build failures lead me to do this:
https://github.com/NixOS/nixpkgs/pull/191983

> @superherointj , can you extract 1-2 build log failures for failed examples? 

Tried to recover logs but was not able to. I'll re-run build.

What seems relevant is:
* `lutris`
  - `opencv` breaks lutris
    opencv logs: [colored](https://termbin.com/18gk) / [no color](https://termbin.com/8rvm)
    `opencv` builds fine at master.
    ![image](https://user-images.githubusercontent.com/5861043/191255046-ca61d5e1-86d0-42e8-9dab-56c7f5ebf822.png)

*  `python310Packages.pysdl2`
  ![image](https://user-images.githubusercontent.com/5861043/191210736-a8efa8db-773d-47b9-9f73-13fcb139f350.png)
