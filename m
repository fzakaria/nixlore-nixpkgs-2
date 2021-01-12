From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: networking.networkmanager.enable fails with "Detected unsafe path transition"
Date: Tue, 12 Jan 2021 10:14:43 +0000
Message-ID: <109034.c758553799@nixpkgs.nixlore.dev>
In-Reply-To: <109034@nixpkgs.nixlore.dev>
References: <109034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109034#issuecomment-758553799
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes this is frankly not uncommon for some nixos configurations. It means that rebuild succeeded but there were some errors when starting new services because the transition from the old to the new configuration involved some complex state which is not handled correctly. From my experience it's usually not a problem but you can just reboot the computer at which point everything will start again from clean (new) state.

While it would be nice to see these issues resolved I don't see that being done any time soon give the complexity of moving from one arbitrary configuration to another and the fact that there seems to be more pressing issues all the time.
