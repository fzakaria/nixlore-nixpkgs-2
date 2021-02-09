From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: spacefm crashes on start
Date: Tue, 09 Feb 2021 09:40:05 +0000
Message-ID: <107242.c775802527@nixpkgs.nixlore.dev>
In-Reply-To: <107242@nixpkgs.nixlore.dev>
References: <107242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107242#issuecomment-775802527
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another idea: a wayland display driver (is this the right wording?) should fall back to x11 support via xwayland if an application cannot run under wayland natively. SpaceFM is a x11 only application, could you try to use `GDK_BACKEND=x11 spacefm` and see if it makes a difference?
