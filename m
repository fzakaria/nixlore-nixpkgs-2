From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prosody: use lua 5.2
Date: Tue, 19 Jul 2022 12:28:07 +0000
Message-ID: <181112.c1188990839@nixpkgs.nixlore.dev>
In-Reply-To: <181112@nixpkgs.nixlore.dev>
References: <181112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181112#issuecomment-1188990839
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@whentze I was in the same situation back then with 5_2 vs 5_2_compat as you seem to be now with 5_4 vs 5_2. “It should work with lua 5.2 now… okay, doesn't work due to those broken dependencies, but works with 5_2_compat”. As long as the tests still work (seems like ofborg did not actually run them?), everything should be fine.
