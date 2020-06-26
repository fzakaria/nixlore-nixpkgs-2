From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] php: replace substituteInPlace to patch
Date: Fri, 26 Jun 2020 09:55:00 +0000
Message-ID: <90339.c650095024@nixpkgs.nixlore.dev>
In-Reply-To: <90339@nixpkgs.nixlore.dev>
References: <90339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90339#issuecomment-650095024
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree with you @aanderse. 

If the code change in the future one has to update the patch etc. Then it would become harder to do overrides to get other versions where the current substitutes just works.

I find these warnings to be harmless and as long as it builds it's fine with these warnings. So doing this is just asking for more issues than it's worth.
