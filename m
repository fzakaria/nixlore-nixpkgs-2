From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ubootPinebookPro: init at 2020.07
Date: Mon, 31 Aug 2020 20:29:16 +0000
Message-ID: <96851.r478931625@nixpkgs.nixlore.dev>
In-Reply-To: <96851@nixpkgs.nixlore.dev>
References: <96851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96851#pullrequestreview-478931625
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Verified it built. I have a strong enough confidence in U-Boot's build system, and our harness around it to know that if it built, it's going to be fine. Coupled with the contributor's testing, and my testing of it out of repository.

I did *not* boot it as I currently have another U-Boot on SPI, and it's a pain to remove to try this, considering it's 99.999% safe :).

Reviewed-by: samueldr <samueldr@users.noreply.github.com>
