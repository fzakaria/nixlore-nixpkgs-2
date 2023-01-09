From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/steam: Add fonts to /usr/share/fonts in the FHS
Date: Mon, 09 Jan 2023 09:45:31 +0000
Message-ID: <195521.c1375344906@nixpkgs.nixlore.dev>
In-Reply-To: <195521@nixpkgs.nixlore.dev>
References: <195521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195521#issuecomment-1375344906
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I think we all agree that adding the `extraFonts` hooks to the `fhsenv` wrapper is a good change, right? The discussion is about what to put there. Maybe instead of hard coding `config.fonts.fonts` we can add a new option to the nixos module (which defaults to `config.fonts.fonts`), so people can decide themselves?
That should also keep the door open to making the list of fonts smaller in the future.
