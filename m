From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add udev-gothic-font and udev-gothic-nf-font
Date: Sun, 08 Oct 2023 12:23:17 +0000
Message-ID: <259668.c1752014834@nixpkgs.nixlore.dev>
In-Reply-To: <259668@nixpkgs.nixlore.dev>
References: <259668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259668#issuecomment-1752014834
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You are still introducing packages into `pkgs/data`, which is not needed anymore. Those commits can be dropped.
also the commit messages should be : 
`udev-gothic-font: init at 1.3.1` and `udev-gothic-nf-font: init at 1.3.1`
