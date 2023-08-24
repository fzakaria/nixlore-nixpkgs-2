From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waybar: enable experimental features
Date: Thu, 24 Aug 2023 12:59:52 +0000
Message-ID: <251115.c1691629745@nixpkgs.nixlore.dev>
In-Reply-To: <251115@nixpkgs.nixlore.dev>
References: <251115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251115#issuecomment-1691629745
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > ~I'm more in favor of reverting #250551, since Hyprland does not support `wlr/workspaces` properly at the moment, and, as @NotAShelf said, `hyprland/workspaces` is not as complete as `wlr/workspaces`.~ I'm in favor of this PR. Hyprland should fully support `wlr/workspaces` soon.
> > No offense, but the PR should've been tested by a few more people before being merged.
> 
> Is the idea that Hyprland will just support straight wlr/workspaces, then and deprecate hyprland/workspaces?

ideally I would like hyprland/workspaces to be a 1:1 replica of wlr/workspaces with the only difference being the usage of IPC. I depend on wlr/workspaces, yknow, *working* so that I may share my waybar configuration between sway and hyprland.

> Is the idea that Hyprland will just support straight wlr/workspaces, then and deprecate hyprland/workspaces?

We have no control over hyprland/workspaces, and I don't even know what it's supposed to achieve over the usage of IPC. Currently it's just a feature incomplete version of wlr/workspaces.
