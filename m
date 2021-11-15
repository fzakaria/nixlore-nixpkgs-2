From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ledger-live-desktop: 2.34.4 -> 2.35.0
Date: Mon, 15 Nov 2021 19:29:47 +0000
Message-ID: <146174.c969246016@nixpkgs.nixlore.dev>
In-Reply-To: <146174@nixpkgs.nixlore.dev>
References: <146174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146174#issuecomment-969246016
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lovesegfault I experienced the same issue you had with SIGSEGV. It happened both on 2.34.4 and 2.35.0. I followed the instructions [here](https://support.ledger.com/hc/en-us/articles/360012598060) on deleting the contents of `~/.config/Ledger\ Live` folder, which didn't solve the problem. Restarting my computer made it go away for some magical reason 🤷 (even after recovering the original contents of the config folder). It also happened regardless of whether the Ledger was connected to the computer or not.
