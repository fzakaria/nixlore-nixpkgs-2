From: "ivankovnatsky" <ivankovnatsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Screensharing support in Wayland with Chromium/Chrome (tracking issue)
Date: Fri, 18 Feb 2022 06:01:08 +0000
Message-ID: <91218.c1043961671@nixpkgs.nixlore.dev>
In-Reply-To: <91218@nixpkgs.nixlore.dev>
References: <91218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91218#issuecomment-1043961671
X-GitHub-Login: ivankovnatsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edrex thanks. I thought I've had that already configured, but somehow chromium reset this config, and/or it appears `--flag-switches-begin --enable-features=` flag does not make a difference: https://github.com/ivankovnatsky/nixos-config/blob/main/system/packages.nix#L52 so I should still go ahead and enable that manually.
