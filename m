From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Deezer
Date: Sun, 29 Jan 2023 17:14:15 +0000
Message-ID: <199763.c1407719839@nixpkgs.nixlore.dev>
In-Reply-To: <199763@nixpkgs.nixlore.dev>
References: <199763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199763#issuecomment-1407719839
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi!
I have done some digging around on that topic yesterday and got it running so far. Sadly it does just work on electron 13, which is super old. You have to enable insecure packages and unfree ofc. You could copy the work in progess state from my flake if you want and if its useful so far for you: https://github.com/Shawn8901/nix-configuration/tree/main/packages/deezer . Applied patches are the same that are applied in the AUR package. As i am not (yet) really happy with the build instructions and not sure if i want to be the maintainer of such a package i am currently not planning to upstream that package. If you want to do so and maintain the package feel free to use my state as a starting point if that helps you.

edit: another approach could be to use this as an upstream repo https://github.com/aunetx/deezer-linux it seems on first look to also include a build tarball step, but i am not really sure if that plays nice with the nix eco system (as we still should replace the bundled electron with ours).
