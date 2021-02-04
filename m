From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix #98209. Test all agda packages
Date: Thu, 04 Feb 2021 17:30:02 +0000
Message-ID: <98214.c773479110@nixpkgs.nixlore.dev>
In-Reply-To: <98214@nixpkgs.nixlore.dev>
References: <98214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98214#issuecomment-773479110
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What do you mean by downstream package? When it builds e.g. `agda-categories`, it needs to build all its dependencies anyways.

Huh. I'm realising that what I have done in `passthru.tests` doesn't make sense. What I really need to test are the _reverse_ dependencies, because those aren't built automatically! Maybe that's what you're asking?
