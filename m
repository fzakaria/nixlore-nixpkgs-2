From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] treewide: use non-binary wrapper for wrapGAppsHook where appropriate
Date: Tue, 10 May 2022 12:00:43 +0000
Message-ID: <172320.c1122296916@nixpkgs.nixlore.dev>
In-Reply-To: <172320@nixpkgs.nixlore.dev>
References: <172320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172320#issuecomment-1122296916
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are also cases like [this](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/window-managers/sway/wrapper.nix) where the implementation is "leaked" to users, but Its not very likely somebody relies on injecting shell code there?
