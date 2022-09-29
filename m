From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vimUtils.buildVimPlugin: prevent building two times
Date: Thu, 29 Sep 2022 12:11:47 +0000
Message-ID: <192733.c1262188979@nixpkgs.nixlore.dev>
In-Reply-To: <192733@nixpkgs.nixlore.dev>
References: <192733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192733#issuecomment-1262188979
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ok thanks for the additionnal details. I would be of the opinion to remove the whole "rtp" thing (for vim plugins), I dont think it makes sense to artifically nest the installation of plugins (which is not the case anymore, just I dont think we will ever go back to the way it was). If someone needs to nest the installs, he can use symlinks.
