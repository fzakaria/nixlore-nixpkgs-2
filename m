From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Change `types.string` error to a warning instead
Date: Thu, 10 Aug 2023 22:29:30 +0000
Message-ID: <248278.c1674007112@nixpkgs.nixlore.dev>
In-Reply-To: <248278@nixpkgs.nixlore.dev>
References: <248278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248278#issuecomment-1674007112
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure if this would be related to docs generation; the nix-darwin and Home Manager manuals don't include user-imported modules. In this case it was the configuration of a user who was having unrelated issues I was debugging that happened to have a local module with a `nullOr string` type. It seems like it's going through assertions machinery, though, so maybe there's something nix-darwin is or isn't doing here that produces worse results than NixOS.
