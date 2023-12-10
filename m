From: "paulhersch" <paulhersch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: (22.11) openrazer module doesn't make user service available
Date: Sun, 10 Dec 2023 22:31:07 +0000
Message-ID: <224371.c1849107800@nixpkgs.nixlore.dev>
In-Reply-To: <224371@nixpkgs.nixlore.dev>
References: <224371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224371#issuecomment-1849107800
X-GitHub-Login: paulhersch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ok found the issue, for some reason i do not understand there was always a symlink to a previous generations' output in the .config/systemd directory, that way it looked legit to me but i just didn't know that it was actually pointing to nothing.

Solved now :)
