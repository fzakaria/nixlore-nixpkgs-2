From: "chewblacka" <chewblacka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onedrivegui: init at 1.0.3
Date: Fri, 06 Oct 2023 11:53:29 +0000
Message-ID: <259224.c1750513142@nixpkgs.nixlore.dev>
In-Reply-To: <259224@nixpkgs.nixlore.dev>
References: <259224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259224#issuecomment-1750513142
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi, the package seem mostly fine. You're missing an entry in the `all-packages` file, so that it can be imported in nixpkgs. The package builds correctly and the application seem to run. I don't have a configuration ready to test it thoroughly.

Many thanks for the detailed and helpful feedback! This is my first package init and is exactly the kind of valuable feedback I was hoping for. I've incorporated all your suggested changes. Also changed the `pname` to `onedrivegui` (instead of `OneDriveGUI`).

Do I still need to manually add an entry to `all-packages`? I wasn't sure what the current convention is for new packages. Looking through recently merged PRs they seem to be all over the shop. Some contain additions to `all-packages`, but most don't. If you could clarify it would be much appreciated!

Many thanks again.

**EDIT: I think I found my answer. From reading the below, I think it's the case that when adding a package by name it's not necessary to add an entry to `all-packages`. Please correct me if I'm misunderstanding. Many thanks!**

https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name#readme
