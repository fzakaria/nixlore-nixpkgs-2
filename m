From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imhex: init at 1.19.3
Date: Thu, 04 Aug 2022 16:55:27 +0000
Message-ID: <184488.c1205523058@nixpkgs.nixlore.dev>
In-Reply-To: <184488@nixpkgs.nixlore.dev>
References: <184488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184488#issuecomment-1205523058
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Awesome! I was just looking for ImHex in Nixpkgs and found this PR. Thank you!

I tried this on my NixOS machine. I haven't used ImHex before. The core functionality seems to be working nicely, but the file dialogs are not working. For example clicking File -> Open File... doesn't show anything. In addition, it seems the patterns are not automatically loaded, for instance, opening an ELF file using command-line didn't show anything in the "pattern data" panel.

I just couldn't figure out how to debug these issues properly and wasn't sure this was related to this Nix package in particular.
