From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [20.03] Nautilus unable to open GVFS paths
Date: Tue, 14 Jul 2020 11:36:48 +0000
Message-ID: <89542.c658130654@nixpkgs.nixlore.dev>
In-Reply-To: <89542@nixpkgs.nixlore.dev>
References: <89542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89542#issuecomment-658130654
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As discussion moved here: #93056
> The gnome guys have a huge gnome-34 update waiting around the corner so that will make my pull request obsolete. (Because they are updating nautilus as well)
> This PR will take over: #85974

@dasj19  Yeah, we really should finish that gnome-34 update for 20.03. I believe that PR is entirely obsolete now because it wasn't merged. The main issue is it needed some build Q.A, and the fact that we don't have any automatic testing to just run the main applications makes it rather difficult. Perhaps we can setup a jobset gnome-20.03 so we can test updates for each release clearly.
