From: "offray" <offray@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gephi can't initialize graph window
Date: Wed, 09 Apr 2025 22:09:31 +0000
Message-ID: <202025.c2791095290@nixpkgs.nixlore.dev>
In-Reply-To: <202025@nixpkgs.nixlore.dev>
References: <202025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202025#issuecomment-2791095290
X-GitHub-Login: offray
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> nix shell nixpkgs#xorg.libXxf86vm nixpkgs#gephi
> nix run github:nix-community/nixGL --impure -- gephi

This was the solution that worked for me finally, after testing the previous ones. 

I'm a newbie on NixOS and after decades using other GNU/Linux distros I feel like a newbie again, but it's a pretty empowering experience, despite of "glitches" and its uniqueness. And finding threads like this one makes a huge difference. I was pretty well located in the first search results and it shows the vitality of the Nix community.

Now I'm wondering if there is a way to change `configuration.nix` (not using flakes yet) to make Gephi available declaratively, without this imperative steps.

Thanks,
