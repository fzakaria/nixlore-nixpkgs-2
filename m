From: "puzzlewolf" <puzzlewolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sequoia: 0.16.0 -> 0.17.0
Date: Wed, 17 Jun 2020 12:19:27 +0000
Message-ID: <90591.c645339670@nixpkgs.nixlore.dev>
In-Reply-To: <90591@nixpkgs.nixlore.dev>
References: <90591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90591#issuecomment-645339670
X-GitHub-Login: puzzlewolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, I noticed (in the log posted in #70646 and the failed build here) that the failing tests are all for the `sequoia-store` package. I guess it's better to deactivate those specific tests than to slow them all down by limiting the number of jobs. 
All tests are run by upstream CI anyway, I guess we can live without a couple ones that prove problematic for our environment. What do you think?
