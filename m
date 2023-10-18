From: "christoph-heiss" <christoph-heiss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openssh: add {Allow,Deny}{Users,Groups} settings
Date: Wed, 18 Oct 2023 08:31:14 +0000
Message-ID: <227442.c1767952891@nixpkgs.nixlore.dev>
In-Reply-To: <227442@nixpkgs.nixlore.dev>
References: <227442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227442#issuecomment-1767952891
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse Removing quirky behavior and having to look up in the opensssh source whether values are appended or replaced when the option is present multiple times is definitely a good thing, I guess.

I'd be happy to implement the approach you drafted - if @teto would also be OK with that, before I change/implement something.
