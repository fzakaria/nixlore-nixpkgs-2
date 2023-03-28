From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking issue: Update Darwin bootstrap files
Date: Tue, 28 Mar 2023 17:15:38 +0000
Message-ID: <222717.c1487311319@nixpkgs.nixlore.dev>
In-Reply-To: <222717@nixpkgs.nixlore.dev>
References: <222717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222717#issuecomment-1487311319
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One reason to update bootstrap tools is it allows the x86_64-darwin stdenv to be bootstrapped with a newer SDK since that needs `pbxz` and the tbd tools. That was a blocker to moving forward with #180931, which replaced the override-based approach with a fully bootstrapped 11.0 stdenv on x86_64-darwin.

I'm not sure I follow. By 'override-based approach', do you mean the `callPackage` solution we have now? Both 10.12 and 11.0 SDKs already use `pbzx`? Isn't a 11.0 stdenv undesirable at this point, or is the plan to bootstrap a 10.12 SDK with a 11.0-based bootstrap tools?

> I can upload new bootstrap tarballs if needed.

Thanks for the offer. I deliberately didn't ping, because I expected some discussion first, but can ping when there is a decision, if you'd rather not stay subscribed. 🙂
