From: "SamLukeYes" <SamLukeYes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pacman: add missing PATHs
Date: Mon, 24 Oct 2022 16:48:38 +0000
Message-ID: <192896.c1289314452@nixpkgs.nixlore.dev>
In-Reply-To: <192896@nixpkgs.nixlore.dev>
References: <192896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192896#issuecomment-1289314452
X-GitHub-Login: SamLukeYes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also added `$out/bin` to the PATH of `pacman-key` to make it work properly when used as a runtime dependency.
