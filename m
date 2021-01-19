From: "NomisIV" <NomisIV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gruvbox-dark-gtk: init at 1.0.1, gruvbox-dark-icons-gtk: init at 1.0.0
Date: Tue, 19 Jan 2021 19:26:43 +0000
Message-ID: <109585.c763074989@nixpkgs.nixlore.dev>
In-Reply-To: <109585@nixpkgs.nixlore.dev>
References: <109585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109585#issuecomment-763074989
X-GitHub-Login: NomisIV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> but you must order them to come DIRECTLY AFTER the commit you want to squash them into

That's exactly what I did, so I don't know what I did wrong.

> I am not sure what you did now but it is not the right thing and merging master into a PR is a big no go.

Are you referring to this pull request [971f2a1](https://github.com/NixOS/nixpkgs/pull/109585/commits/971f2a1ca022921e3066daa19809453ed64fc917)? If yes, I don't know how to avoid doing that. After the rebase git wanted me to pull changes for some reason, and since I had local unpushed commits, the merge emerged.

Is there a simple way to rescue this disaster? I'm thinking of attempting something like [this](https://gist.github.com/dsci/1347672/da3dbda654fb0947aec4a43218bd64c2acdf7871), but figured I should probably ask someone who knows what to do before I screw things up more.

Another thing I could try is to start from scratch and redo the changes in the PR, but I'd like to learn how to do it properly too.

I learn from my mistakes ;)
