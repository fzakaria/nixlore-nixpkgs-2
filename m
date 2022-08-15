From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jabref: add GSettings schemas path
Date: Mon, 15 Aug 2022 12:13:25 +0000
Message-ID: <185019.c1214944049@nixpkgs.nixlore.dev>
In-Reply-To: <185019@nixpkgs.nixlore.dev>
References: <185019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185019#issuecomment-1214944049
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

please use wrapGAppsHook instead. It will take care of more than just gsettings paths. To prevent wrapping a wrapper, you can add flags to those that wrapGAppsHook uses like this https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/misc/gmtp/default.nix#L28
