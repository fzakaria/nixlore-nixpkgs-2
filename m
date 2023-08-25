From: "iFreilicht" <iFreilicht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking issue: mesa on darwin
Date: Fri, 25 Aug 2023 06:03:46 +0000
Message-ID: <233265.c1692813146@nixpkgs.nixlore.dev>
In-Reply-To: <233265@nixpkgs.nixlore.dev>
References: <233265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/233265#issuecomment-1692813146
X-GitHub-Login: iFreilicht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see, thank you for the explanation. I'd be willing to try and turn this into a less hacky solution that is fit to be merged.
My approach would be to split libGL into two platform-specific packages and one meta-package that automatically chooses the correct version depending on host-platform, and mention that in the description of the meta-package. I think that would prevent confusion about different versions when searching on search.nixos.org.

If you'd rather make these changes yourself (which honestly might be quicker), I'd be happy to review and test them.
