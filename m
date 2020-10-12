From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pantheon: no wallpapers
Date: Mon, 12 Oct 2020 22:14:04 +0000
Message-ID: <100293.c707371856@nixpkgs.nixlore.dev>
In-Reply-To: <100293@nixpkgs.nixlore.dev>
References: <100293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100293#issuecomment-707371856
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce. This is a bug in application, probably. I changed how this plugin collects wallpapers a while ago, and that was for it to pickup a background directory from `XDG_DATA_DIRS`. There was one regression that got a committed fix as well. Last time I checked it seemed to work, maybe it was because it copied system backgrounds locally and making thumbnails for those was the only thing that worked on our setup. Anyways we should forward it upstream.
