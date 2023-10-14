From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskell.compiler.ghc98: init at 9.8.1
Date: Sat, 14 Oct 2023 22:50:42 +0000
Message-ID: <260138.c1763200765@nixpkgs.nixlore.dev>
In-Reply-To: <260138@nixpkgs.nixlore.dev>
References: <260138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260138#issuecomment-1763200765
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

a63c085661f8c13974fbd6434bb1a7c748a4d750!

Remaining tasks:

- As hinted in the todo, look into the hyperlinked source stuff. I had a test build that was under 3GB—if that ends up being replicated on Hydra, we may never need to do this (fingers crossed!). Unfortunately, user flavours are a proper nightmare in hadrian unless you are happy copy pasting a lot of code.
- Package an appropriate bindist. I'll probably go for 9.6.3 here, since it'll also bootstrap 9.10; some hadrian-related simplifications to the packaging can also likely be done.
