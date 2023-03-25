From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Assert that fish configuration is enabled if any user has fish as their shell
Date: Sat, 25 Mar 2023 13:16:47 +0000
Message-ID: <211603.c1483821480@nixpkgs.nixlore.dev>
In-Reply-To: <211603@nixpkgs.nixlore.dev>
References: <211603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211603#issuecomment-1483821480
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have quite a lot customizations of my `zsh` config for my user. It wouldn't make sense to have that at the system level. I fell like this could be a common usecase: Every user should be able to customize their shell.

If I do `sudo -E -u root -s` I have my normal user `zsh` shell as root. 
Just out of curiosity: What would happen, if I don't pass `users.users."gador".shell = pkgs.zsh;` and only use the home-manager config?
