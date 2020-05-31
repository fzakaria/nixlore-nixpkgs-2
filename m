From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipenv: 2018.11.26 -> 2020.5.28
Date: Sun, 31 May 2020 20:13:19 +0000
Message-ID: <89164.c636522690@nixpkgs.nixlore.dev>
In-Reply-To: <89164@nixpkgs.nixlore.dev>
References: <89164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89164#issuecomment-636522690
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The problem is my limited experience with nix so I'm just trying to mimic things and names that I already saw somewhere in the code, so I think you are right buildRuntimeDeps is not good name for that.

Yeah. I myself thought about renaming the variable now that it holds a function rather than a list, but I'm not aware of any naming convention in Nix to indicate that fact. Some functions seem to be named after what they do, others after what they return.

> Let me know if I should push your original patch and thanks for your help.

If you feel that it's an improvement, sure. I'm probably not that much more experienced in Nix than you. Feel free to use my commit https://github.com/das-g/nixpkgs/commit/82b639eeea1fa0cc2199ae489903e1c75acd3974 as-is or to fold it into yours, whichever you prefer.

If we need expert judgment, maybe @FRidh or @jonringer (code owners of Python related things in NixPkgs) can chime in?
https://github.com/NixOS/nixpkgs/blob/5e898d1cb86ef524e1000de7732ecccc4a616b2d/.github/CODEOWNERS#L64-L71
