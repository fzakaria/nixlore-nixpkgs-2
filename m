From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Fast nixos test eval
Date: Thu, 11 May 2023 18:05:41 +0000
Message-ID: <230523.c1544455164@nixpkgs.nixlore.dev>
In-Reply-To: <230523@nixpkgs.nixlore.dev>
References: <230523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230523#issuecomment-1544455164
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Individual test are not worth reporting on, but we could announce that this is happening.

Individual no, general notice yes. (with limited examples) :)

> 
> > warning / deprecation notice
> 
> They're not really a public interface, in the sense that nixpkgs is a library of packages and modules and whatnot, but it is a frequently used user interface nonetheless.

That's true, but we are big enough to make it nice for people working with internal APIs to be noticed about changes I believe. People who does this work are the most likely to read the changelog properly, so it's extra appreciated I believe.

> Speaking of policy, this should probably be a formal community decision before we migrate other people's tests. Do you think it should be an RFC?

I don't believe it should be a RFC, test ownership is already inferior to module ownership which is itself inferior to package ownership.

But we should definitely ping maintainers on each of their tests when they are listed as maintainers, but I would not block any decision on them.
