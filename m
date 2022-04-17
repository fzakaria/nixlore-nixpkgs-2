From: "hqurve" <hqurve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octave-kernel: 0.32.0 -> 0.34.2
Date: Sun, 17 Apr 2022 00:20:16 +0000
Message-ID: <164189.c1100776078@nixpkgs.nixlore.dev>
In-Reply-To: <164189@nixpkgs.nixlore.dev>
References: <164189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164189#issuecomment-1100776078
X-GitHub-Login: hqurve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It is not an error if you set your nix path appropriately :P

lol


The errors you are experiencing are basically the same as when I use the version before this PR
![Screenshot from 2022-04-16 19-50-30](https://user-images.githubusercontent.com/53281855/163694625-64966abd-bd2c-47cc-af9a-d01033243d57.png)

With PR:
![Screenshot from 2022-04-16 19-52-16](https://user-images.githubusercontent.com/53281855/163694659-d696278a-9d63-45e8-a10c-ad57d27ea546.png)

Out of curiosity, I attempted, it in a pure shell by using `nix-shell --pure -p hello` and running the outputted binary. I got this

![Screenshot from 2022-04-16 19-55-55](https://user-images.githubusercontent.com/53281855/163694752-9bdd0244-6949-483c-9f36-bb8d9a3ef29b.png)

However, when I overrode it to use octaveFull, the plot works well. My user environment uses octaveFull; I didnt even think of that being an issue. Should we default to octaveFull?
