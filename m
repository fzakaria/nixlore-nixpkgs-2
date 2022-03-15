From: "cyclic-pentane" <cyclic-pentane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Declarative user profile pictures
Date: Tue, 15 Mar 2022 14:24:32 +0000
Message-ID: <163080.c1068048181@nixpkgs.nixlore.dev>
In-Reply-To: <163080@nixpkgs.nixlore.dev>
References: <163080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163080#issuecomment-1068048181
X-GitHub-Login: cyclic-pentane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Doesn't `~/.face` also work? Seems reasonably declarative...

Yes, that seems like something that could be integrated easily into home-manager. However, according to my understanding, the accountsservice user files (`/var/lib/AccountsService/users/<username>`) need to have an `Icon` entry specifying `/home/<username>/.face` as the user profile picture, which is not the case by default on my GNOME install. And even apart from that, there seem to be permission issues with it (https://github.com/NixOS/nixpkgs/issues/73976)
