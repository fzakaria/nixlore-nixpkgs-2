From: "jonaslanglotz" <jonaslanglotz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: plausible
Date: Wed, 08 Mar 2023 20:30:50 +0000
Message-ID: <220178.c1460838367@nixpkgs.nixlore.dev>
In-Reply-To: <220178@nixpkgs.nixlore.dev>
References: <220178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220178#issuecomment-1460838367
X-GitHub-Login: jonaslanglotz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd be willing to help here in some capacity, but as I've said I'm new to Nix, so I would atleast need some guidance.

I feel there are two ways of going forward here: either updating the package to not use `npm bin` while still pinning the same underlying version of plausible OR updating the package to use a newer version of plausible, which would mitigate the issue.

With the first solution, I'm not sure what would happen with the version number. Would it stay the same, basically applying a fix for the already released version so it works again? Or would the version be incremented to something else (1.4.4.2?) to reflect the change, with the already published version remaining in a broken state?

It would be helpful if someone with more experience could comment on this topic, or atleast point me in the right direction. I saw some stuff in the docs about backporting, but I'm not sure if this applies here.
