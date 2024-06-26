From: "michaelBelsanti" <michaelBelsanti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] appimageTools: add libmpg123 to the environment
Date: Wed, 26 Jun 2024 22:37:33 +0000
Message-ID: <258852.c2192732150@nixpkgs.nixlore.dev>
In-Reply-To: <258852@nixpkgs.nixlore.dev>
References: <258852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258852#issuecomment-2192732150
X-GitHub-Login: michaelBelsanti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am a bit worried that this list will get longer and longer. Do we have any good alternatives available?

@SuperSandro2000 The only real alternative I can see is convincing upstream to include these packages for each software we have available, which many might not be receptive to, as this issue is pretty exclusive to NixOS. Right now, I think the best option is to continue to add the necessary libraries. I would expect the majority of dependencies in this list to already exist on the users machine, so it at least should not result in much being added to their nix stores.
