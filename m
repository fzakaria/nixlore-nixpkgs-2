From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/test-driver: add wait_before_entry
Date: Thu, 28 Apr 2022 15:44:21 +0000
Message-ID: <170636.c1112366234@nixpkgs.nixlore.dev>
In-Reply-To: <170636@nixpkgs.nixlore.dev>
References: <170636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170636#issuecomment-1112366234
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe the same functionality but with a different, more explicit interface would be better and simpler:

That looks very nice. On the implementation side: "your" polling condition *is* the old polling condition with an additional piece of functionality, so i suggest implementing this with a decorating subclass of polling_condition. i think this has great potential of not making the existing code more complicated, what do you think?
