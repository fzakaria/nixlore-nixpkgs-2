From: "aaronjanse" <aaronjanse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] buildRustPackage: support custom targets
Date: Fri, 21 Aug 2020 21:08:06 +0000
Message-ID: <95542.c678499883@nixpkgs.nixlore.dev>
In-Reply-To: <95542@nixpkgs.nixlore.dev>
References: <95542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95542#issuecomment-678499883
X-GitHub-Login: aaronjanse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can we have also an derivation that exercise this feature? 

Yeah, that sounds like a good idea. Maybe add a derivation [1] with a new target (`x86_64-unknown-blog_os`)?

[1] https://github.com/phil-opp/blog_os/tree/first_edition_post_4
