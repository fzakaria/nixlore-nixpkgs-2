From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Launch GameScope/Steam session from Display Manager
Date: Thu, 27 Apr 2023 17:33:06 +0000
Message-ID: <187507.c1526076857@nixpkgs.nixlore.dev>
In-Reply-To: <187507@nixpkgs.nixlore.dev>
References: <187507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187507#issuecomment-1526076857
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks my config on master. I only had `programs.steam.enable = true;` and it failed with ``error: The option `programs.steam.gamescopeSession' is used but not defined.``. This is exactly the same as https://github.com/NixOS/nixpkgs/pull/187507#issuecomment-1353161605 which is ignored somehow.
