From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsStatic.go: build fails
Date: Sat, 17 Dec 2022 00:53:02 +0000
Message-ID: <196111.c1355885709@nixpkgs.nixlore.dev>
In-Reply-To: <196111@nixpkgs.nixlore.dev>
References: <196111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196111#issuecomment-1355885709
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First. Thanks for taking the time to answer on this topic. It's been a while I am looking for a solution to this.

> - The most simple and obvious option is to build an own musl bootstrap go compiler (via nixpkgs pkgsCross.musl64.go), host it somewhere and in the pkgsMusl package set download and use that.

Do you think would be possible to do this without having to host the binary externally? I don't know how to avoid the loop between pkgsCross.musl64.go and pkgsMusl.go.

I made some experiments today with this but they went nowhere.
