From: "BANanaD3V" <BANanaD3V@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flashprint: init at 5.6.1
Date: Tue, 22 Aug 2023 16:01:43 +0000
Message-ID: <241474.c1688491108@nixpkgs.nixlore.dev>
In-Reply-To: <241474@nixpkgs.nixlore.dev>
References: <241474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241474#issuecomment-1688491108
X-GitHub-Login: BANanaD3V
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wonder if you can disable wayland for this so that it isn't broken. Maybe wayland is just not supported?

Do it. That's what flatpak does and it runs great after xwayland for me, just using force zero scaling and font scaling inside the app. You can put `export QT_QPA_PLATFORM=xcb` into .desktop
