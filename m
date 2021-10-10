From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pantheon.switchboard-plug-parental-controls: init at 8.0.1
Date: Sun, 10 Oct 2021 10:05:53 +0000
Message-ID: <140430.c939447101@nixpkgs.nixlore.dev>
In-Reply-To: <140430@nixpkgs.nixlore.dev>
References: <140430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140430#issuecomment-939447101
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Failed to create file “/etc/pantheon-parental-controls/daemon.conf

Services on NixOS usually have their state in `/var/lib` while `/etc` is declaratively configured using NixOS. So we should move it there.

>Looking at the build result, I think some NixOS options can be created for this but I am not sure if the GUI interface will be still useful

yeah, that would make the GUI obsolete and that is what pantheon users would want to use
