From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nuget-to-nix failes to resolve packages properly
Date: Tue, 17 Oct 2023 17:54:08 +0000
Message-ID: <261049.c1766895782@nixpkgs.nixlore.dev>
In-Reply-To: <261049@nixpkgs.nixlore.dev>
References: <261049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/261049#issuecomment-1766895782
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If your nuget.config is valid and nuget-to-nix fails because of that line, we should add some workaround for it.

As for rewriting it in rust, I don't that helper is best suited for that language ;). We definitely should start to move away from bash to ease maintenance, but I feel like an easier-to-work-with language like Python or Javascript (or maybe C# or F#, to stay consistent with the ecosystem :)) would be a better choice.
