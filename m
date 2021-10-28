From: "robbins" <robbins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wayland by default now on KDE (??) + clock broken
Date: Thu, 28 Oct 2021 17:27:57 +0000
Message-ID: <143272.c954051902@nixpkgs.nixlore.dev>
In-Reply-To: <143272@nixpkgs.nixlore.dev>
References: <143272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/143272#issuecomment-954051902
X-GitHub-Login: robbins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same, I also get the broken clock, unless I remove the timezone setting from configuration.nix and get UTC.

I saw some people saying Plasma's systemd startup fixes it? Altho IIRC the PR for that was merged but the systemd service isn't running by default.
