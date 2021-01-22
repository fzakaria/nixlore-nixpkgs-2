From: "tfmoraes" <tfmoraes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] toolbox: init at 0.0.99
Date: Fri, 22 Jan 2021 13:39:53 +0000
Message-ID: <110473.c765402755@nixpkgs.nixlore.dev>
In-Reply-To: <110473@nixpkgs.nixlore.dev>
References: <110473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110473#issuecomment-765402755
X-GitHub-Login: tfmoraes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>     * If anyone else could test this, that would be great! It seems to work on my system fine, with the exception that the container complains about zsh missing `Error: command /run/current-system/sw/bin/zsh not found in container fedora-toolbox-32`, which makes sense, because we're not injecting that into the container.

This problem also happens in Fedora if the user shell is not Bash.
