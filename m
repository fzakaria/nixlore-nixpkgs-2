From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mupdf: actually build and install the shared libraries version
Date: Mon, 26 Jun 2023 12:13:13 +0000
Message-ID: <237199.c1607343333@nixpkgs.nixlore.dev>
In-Reply-To: <237199@nixpkgs.nixlore.dev>
References: <237199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237199#issuecomment-1607343333
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Feel free to revert this commit, I didn't realize that so many people had written workarounds around what is an obvious bug in the derivation (it was literally unusable unless you went and duplicated all its build inputs into your own build inputs). Frankly I don't have that much motivation to clean up other people's mess. Thanks for tracking down these Hydra failures.

If it had taken less than 2 weeks for a breakage to get noticed perhaps I'd still have some interest in fixing this, but I'm not about to dive back into this now.
