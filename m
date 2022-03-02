From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plasma5+XMonad option missing in login manager
Date: Wed, 02 Mar 2022 16:30:18 +0000
Message-ID: <150741.c1057122227@nixpkgs.nixlore.dev>
In-Reply-To: <150741@nixpkgs.nixlore.dev>
References: <150741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150741#issuecomment-1057122227
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This option was accidentally included in the past because we used a session script to start Plasma instead of the `.desktop` files. You may configure your window manager in Plasma through the `System Settings` application.
