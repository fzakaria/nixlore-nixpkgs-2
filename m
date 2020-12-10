From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] GlobalProtect-OpenConnect: init at 1.2.6
Date: Thu, 10 Dec 2020 02:32:55 +0000
Message-ID: <106465.c742195337@nixpkgs.nixlore.dev>
In-Reply-To: <106465@nixpkgs.nixlore.dev>
References: <106465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106465#issuecomment-742195337
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the thorough review, @SuperSandro2000.  I did some fetching and rebasing so I could be clear on which of your suggestions were semantic versus only formatting.  I've included the semantic suggestions and the two fixes you suggested (`OS = "Darwin"` and passing the darwin `PCSC` framework individually) in this PR.

With regard to the formatting changes, I've put them on a separate branch: https://github.com/jerith666/nixpkgs/compare/globalprotect-vpn...jerith666:globalprotect-vpn-formatting.  Is there a style guide you're following that led you to these changes, which I could keep in mind for future work?  Or are they more of your personal preference?
