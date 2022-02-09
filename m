From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules/misc/wordlist: init
Date: Wed, 09 Feb 2022 18:21:23 +0000
Message-ID: <158034.r877876550@nixpkgs.nixlore.dev>
In-Reply-To: <158034@nixpkgs.nixlore.dev>
References: <158034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158034#pullrequestreview-877876550
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

we just tested simple concatenation of wordlists for `look` (which seems the main use case in the linked issue?), and it doesn't work. :confused:  `look` requires the word list to be sorted to function, so this module has to sort its word lists as well. (and if we have to use more complicated methods of building the final wordlist we can also insert a `\n` between two files, obviating the need for a trailing `\n` on every file)

apart from that this module does look good now though.
