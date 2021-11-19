From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nfd: init at 0.7.1
Date: Fri, 19 Nov 2021 01:27:41 +0000
Message-ID: <144010.c973644265@nixpkgs.nixlore.dev>
In-Reply-To: <144010@nixpkgs.nixlore.dev>
References: <144010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144010#issuecomment-973644265
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, thanks. I was thinking that the default config.sample would still be in the nix store, but nfd would look for its configuration at runtime in /etc like other nix packages. But I couldn't see a straightforward way to do this without patching, so requiring the config to be specified with -c seems reasonable.

I'm not sure what exporting PREFIX does, could you explain that last commit? (In other words, what was wrong before that? It looked like everything was already being installed to the nix store as it should be.) Other than that this looks good to me :)
