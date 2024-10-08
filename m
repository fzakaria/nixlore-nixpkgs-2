From: "ppenguin" <ppenguin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Refactor platformio fix ide
Date: Tue, 08 Oct 2024 09:45:34 +0000
Message-ID: <237313.c2399374209@nixpkgs.nixlore.dev>
In-Reply-To: <237313@nixpkgs.nixlore.dev>
References: <237313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237313#issuecomment-2399374209
X-GitHub-Login: ppenguin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is this pull request still being considered/reviewed? It really sucks not being able to use PIO at all on NixOS

Yes, but you can use it already, just use this PR for the PIO package, see also the [wiki](https://wiki.nixos.org/w/index.php?title=Platformio&mobileaction=toggle_view_desktop)

I'm still waiting for one of the original package authors to chime in, since I've currently neither the time nor the skills to land this PR in a consistent way (i.e. using correct passthrough's and what not to make sure both vscode and standalone function uses the same pyenv, a correct FHS, etc.)
