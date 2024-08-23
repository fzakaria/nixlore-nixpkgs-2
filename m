From: "jaymehta-g" <jaymehta-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS boots to tty1 instead of graphical session
Date: Fri, 23 Aug 2024 14:46:17 +0000
Message-ID: <251974.c2307245499@nixpkgs.nixlore.dev>
In-Reply-To: <251974@nixpkgs.nixlore.dev>
References: <251974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/251974#issuecomment-2307245499
X-GitHub-Login: jaymehta-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @alois31 I am sorry if my question is stupid, but i am new to Nixos. Where do i have to paste the following code: `services.xserver.displayManager.sddm.settings.General.DisplayServer = "x11-user"`

Thanks for this, I had the same issue and this worked!
