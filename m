From: "lychronicity" <lychronicity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Module request: Nushell configuration
Date: Thu, 06 Jul 2023 01:28:37 +0000
Message-ID: <193880.c1622783886@nixpkgs.nixlore.dev>
In-Reply-To: <193880@nixpkgs.nixlore.dev>
References: <193880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/193880#issuecomment-1622783886
X-GitHub-Login: lychronicity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah!  I didn't see the OP's updated issue description; my apologies.

Regarding my [previous comment](https://github.com/NixOS/nixpkgs/issues/193880#issuecomment-1622611744), I might be talking about a completely different issue?  That being, having the ability to configure nushell _as the default user shell_ with the correct nix environment variables and such.

@devurandom is what I described above what you're after or are you just looking to be able to run nushell _alongside_ the default shell?

If you're interested, I actually have nushell working with starship currently, thanks to the home-manager [starship module](https://github.com/nix-community/home-manager/blob/master/modules/programs/starship.nix) and also setting [programs.starship.enableNushellIntegration](https://nix-community.github.io/home-manager/options.html#opt-programs.starship.enableNushellIntegration) to true, but again, I'm not able to set nushell as my default user shell due to the `PATH`ing issue I described in my [previous comment](https://github.com/NixOS/nixpkgs/issues/193880#issuecomment-1622611744).  Currently, my workflow is, launch into the default shell (`bash` in my case) then start up `nu`, which then inherits all the environment variables from `bash`.

Happy to share my config with you if you'd like. 🙂
