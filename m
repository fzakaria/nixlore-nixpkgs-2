From: "ianthehenry" <ianthehenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3: set an explicit high priority
Date: Sun, 13 Jun 2021 21:30:29 +0000
Message-ID: <126038.c860272864@nixpkgs.nixlore.dev>
In-Reply-To: <126038@nixpkgs.nixlore.dev>
References: <126038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126038#issuecomment-860272864
X-GitHub-Login: ianthehenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After looking through other derivations with the same problem, I have to agree. I happened to run into the issue with `python3`, but this same problem affects `bash`, `ruby`, `sqlite`, and over a hundred other top-level packages. I don't think `python3` is any more likely to be installed by a new user than one of those, and I certainly don't want to change all of them...
