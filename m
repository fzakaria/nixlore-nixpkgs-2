From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [22.11] nushell0_75: init at 0.75.0
Date: Wed, 08 Feb 2023 12:02:05 +0000
Message-ID: <214904.c1422484407@nixpkgs.nixlore.dev>
In-Reply-To: <214904@nixpkgs.nixlore.dev>
References: <214904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214904#issuecomment-1422484407
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The current state does seem less than ideal, but I don't personally think a backport of a specific version is a proper solution. The stable release by design is a point in time snapshot of versions.

My concern is that we are exposing quite an old, potentially buggy, and officially unsupported version with no clear alternative on 22.11. I agree this is not optimal, so maybe such packages should not be included in the stable releases?
 
> I would not expect such a package to receive a backport, and I don't think it appropriate to add an arbitrary version package for it. What happens when 0.76.0 is released in a week? And then the week after that?

yeah, I was not going to do too much work before validating the approach, but one idea idea would be to support all the incompatible versions between the pinned `pkgs.nushell` and the latest release, then start back over at 23.11.
