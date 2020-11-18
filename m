From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vkBasalt: init at 0.3.2.2
Date: Wed, 18 Nov 2020 01:13:55 +0000
Message-ID: <92401.c729312132@nixpkgs.nixlore.dev>
In-Reply-To: <92401@nixpkgs.nixlore.dev>
References: <92401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92401#issuecomment-729312132
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@TheEvilSkeleton Thanks, this could be useful if we want to create a NixOS module for system-wide configuration, but right now there's still the problem with selecting the 32bit vs 64bit library when running a 32bit or 64bit executable. This can be hacked around by creating two Vulkan layers for each build like in my original commit, but a proper solution is blocked by #101597.
