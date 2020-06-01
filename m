From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway: deterministic .desktop file
Date: Mon, 01 Jun 2020 09:45:36 +0000
Message-ID: <89179.c636745370@nixpkgs.nixlore.dev>
In-Reply-To: <89179@nixpkgs.nixlore.dev>
References: <89179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89179#issuecomment-636745370
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This might be similar to what has already been suggested, but I think the necessary changes for home-manager are:
- Make `sway.package` be nullable
- Update the documentation on `sway.package` to say that if you are using the nixos sway module you should set this to null to avoid overwriting this

Would this fix all the issues?
