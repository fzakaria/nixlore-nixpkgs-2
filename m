From: "Pacman99" <Pacman99@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deadd-notification-center: init at 1.7.2
Date: Thu, 28 May 2020 18:24:42 +0000
Message-ID: <89118.c635517951@nixpkgs.nixlore.dev>
In-Reply-To: <89118@nixpkgs.nixlore.dev>
References: <89118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89118#issuecomment-635517951
X-GitHub-Login: Pacman99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@IvarWithoutBones https://github.com/phuhl/linux_notification_center/pull/28 the nix section for stack is supposed to be added. Even then I'm not sure how to package with stack compilation.

I can try it with `haskell.lib.buildStackProject`, but is it okay to create a package with that? I thought it was meant for development purposes.
