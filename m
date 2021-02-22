From: "joseph-long" <joseph-long@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: After upgrading from 20.03 to 20.09, mysql no longer starts
Date: Mon, 22 Feb 2021 22:06:01 +0000
Message-ID: <100177.c783708553@nixpkgs.nixlore.dev>
In-Reply-To: <100177@nixpkgs.nixlore.dev>
References: <100177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100177#issuecomment-783708553
X-GitHub-Login: joseph-long
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If this mitigation is for a particular vulnerability, please point me to the relevant issue or discussion on the NixOS security Discourse.

As far as I can tell, you made a change without respecting system.stateVersion that broke working configurations in order to.. very slightly tweak the privilege separation of the pre-start scripts? This hardly seems like an emergency vulnerability mitigation, but again, if there's something I'm missing here, I'm open to learning why this was worth breaking users' existing configurations.
