From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxKernel.packages.linux_stable: init as reference
Date: Fri, 19 May 2023 06:15:02 +0000
Message-ID: <231285.c1554062851@nixpkgs.nixlore.dev>
In-Reply-To: <231285@nixpkgs.nixlore.dev>
References: <231285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231285#issuecomment-1554062851
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've changed my mind a bit. Sorry for the noise. If anyone wants to take this change further, please do.

 - Disabling aliases in the NixOS tests was a mistake, because evaluation errors are not handled well by Hydra.
 - We don't have proper alias deprecation in Nixpkgs. I don't see why I should put in the effort to migrate anything if we can't expect users to do the same because we can't help them with a warning message. Removal of aliases is not helpful and not realistic at this point.
 - The default kernel is stable? I think this addition only adds to the confusion.
 - There's basically no documentation for this, so I don't know how to contribute properly.

These are too many problems for me to fix at this time. A dive into rabbit holes fairly often, but usually in other parts of nixpkgs / NixOS. I'm going to bias myself to the parts where I'm productive; can't do everything.
