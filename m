From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Screensharing support in Wayland with Chromium/Chrome (tracking issue)
Date: Mon, 05 Jul 2021 08:45:07 +0000
Message-ID: <91218.c873926589@nixpkgs.nixlore.dev>
In-Reply-To: <91218@nixpkgs.nixlore.dev>
References: <91218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91218#issuecomment-873926589
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something seems to be wrong in the plasma5 session too. Screen sharing / recording fails with: `org.freedesktop.impl.portal.desktop.kde[25197]: xdp-kde-screencast: zkde_screencast_unstable_v1 does not seem to be available`

Also it looks like there is no `xdg-desktop-portal-kde` user service at all, only the base `xdg-desktop-portal` service even though the plasma module explicitly adds the kde portal to extraPortals.
