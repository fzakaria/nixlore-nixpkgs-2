From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waybar: enable experimental features
Date: Thu, 24 Aug 2023 08:00:54 +0000
Message-ID: <251115.c1691200029@nixpkgs.nixlore.dev>
In-Reply-To: <251115@nixpkgs.nixlore.dev>
References: <251115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251115#issuecomment-1691200029
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Come to think of it, this is not a reliable solution as is. We need to provide the hyprland-specific workspaces patch regardless of experimental patches.

@khaneliman I would like to suggest reverting the removal of waybar-hyprland. It was a breaking change that we cannot quite substitute for.
