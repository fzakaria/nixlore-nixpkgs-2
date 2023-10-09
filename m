From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Advanced options
Date: Mon, 09 Oct 2023 09:53:35 +0000
Message-ID: <257300.c1752698404@nixpkgs.nixlore.dev>
In-Reply-To: <257300@nixpkgs.nixlore.dev>
References: <257300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/257300#issuecomment-1752698404
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> what would you consider a good reason for marking something as "advanced"?

Things that are unlikely to be required as part of the first few iterations of a new configuration may distract or overwhelm users.


> It absolutely is if you're on a high-res display.

Don't we have a high level bool that takes care of that for the whole configuration?


> Personally I love the idea that all the configuration is surfaced equally

Treating configuration equally is an important part of making it declarative, so I definitely see value in that.
I think we disagree about the degree to which we want to present them equally.
