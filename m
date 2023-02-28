From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] setup-hooks/strip: add stripExclude
Date: Tue, 28 Feb 2023 10:37:53 +0000
Message-ID: <218783.c1447947315@nixpkgs.nixlore.dev>
In-Reply-To: <218783@nixpkgs.nixlore.dev>
References: <218783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218783#issuecomment-1447947315
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ###### Description of changes
> **This is a mass rebuild** as it alters a stdenv hook.
> 
> Originally suggested in [#34227 (comment)](https://github.com/NixOS/nixpkgs/pull/34227#discussion_r163770892), and reappeared recently in #218712
> 
> I wanted this to be usable from nix as e.g. `stripExclude = ["*.rlib"];`, but I couldn't figure out how to pass through an `*` without bash making my life hard. So it's now a list of extensions, and we add the `*.` in the hook itself. I believe the code as written will work correctly (i.e. avoid escaping issues), but I'd appreciate extra reviews of my bash-fu.

Apologies for turning into a draft, I think that such mass rebuilds should go through staging first, our contributing guide explain how to retarget your PR (please be wary of mass pinging everyone if you include foreign commits).
