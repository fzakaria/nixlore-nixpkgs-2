From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waybar: enable experimental features
Date: Thu, 24 Aug 2023 12:53:01 +0000
Message-ID: <251115.c1691619257@nixpkgs.nixlore.dev>
In-Reply-To: <251115@nixpkgs.nixlore.dev>
References: <251115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251115#issuecomment-1691619257
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Come to think of it, this is not a reliable solution as is. We need to provide the hyprland-specific workspaces patch regardless of experimental patches.
> 
> @khaneliman I would like to suggest reverting the removal of waybar-hyprland. It was a breaking change that we cannot quite substitute for.

What do you need from wlr/workspaces that isn't in hyprland/workspaces? The previous waybar-hyprland overlay being from removed from hyprland flake and the version in nixpkgs broke workspace switching to me and i switched to hyprland/workspaces and that worked again. I started upstreaming changes to https://github.com/Alexays/Waybar/pull/2429 to get back feature parity.
