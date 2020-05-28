From: "Pacman99" <Pacman99@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deadd-notification-center: init at 1.7.2
Date: Thu, 28 May 2020 19:04:18 +0000
Message-ID: <89118.c635537865@nixpkgs.nixlore.dev>
In-Reply-To: <89118@nixpkgs.nixlore.dev>
References: <89118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89118#issuecomment-635537865
X-GitHub-Login: Pacman99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried building from source here: https://github.com/Pacman99/nixpkgs/blob/notification-center-fromsource/pkgs/applications/misc/linux-notification-center/default.nix

I can't get it to build, it outputs: `/nix/store/...linux_notification_center-1.7.2.drv' has '__noChroot' set, but that's not allowed when 'sandbox' is 'true'` sandbox=true is default for nix, so it can't be shipped as a package. I tried to set it to false, but the same error came, since I guess its still "set". Not sure how to proceed from there.
