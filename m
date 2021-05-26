From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix derivations setting `createFindlibDestdir` in `nix-shell`
Date: Wed, 26 May 2021 13:28:35 +0000
Message-ID: <121992.c848770398@nixpkgs.nixlore.dev>
In-Reply-To: <121992@nixpkgs.nixlore.dev>
References: <121992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121992#issuecomment-848770398
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't really consider this option because I thought it would be a huge task. Checking now with grep, I see that there are still 116 occurrences. That's a lot but indeed not that many compared to the 812 occurrences of `buildDunePackage`. So if you are up to the task, I'd be happy with the solution you propose.
