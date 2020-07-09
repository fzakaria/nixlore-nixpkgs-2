From: "justin-gerhardt" <justin-gerhardt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] powerline: fix fish integration
Date: Thu, 09 Jul 2020 22:05:58 +0000
Message-ID: <92808.c656373772@nixpkgs.nixlore.dev>
In-Reply-To: <92808@nixpkgs.nixlore.dev>
References: <92808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92808#issuecomment-656373772
X-GitHub-Login: justin-gerhardt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you want to test that it works you can install the patched powershell package, install fish, and run `powerline-setup` in the fish shell. You should now see the powerline prompt (On the current version you would get a not found error). Note: You may see some font breaking on the prompt depending on the terminal/font.
