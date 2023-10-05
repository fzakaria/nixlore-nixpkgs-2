From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: FreeFileSync: No GSettings schemas are installed on the system
Date: Thu, 05 Oct 2023 07:41:17 +0000
Message-ID: <222755.c1748284832@nixpkgs.nixlore.dev>
In-Reply-To: <222755@nixpkgs.nixlore.dev>
References: <222755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222755#issuecomment-1748284832
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Does adding `wrapGAppsHook` to `nativeBuildInputs` work for you?
> 
> How does one add this in their configuration.nix file? Do we just add pkgs.wrapGAppsHook into our environment.systempackages?

No, it's not supposed to be used like that. You can try adding gtk3 but no guarantees because issues like this should be fixed properly.
