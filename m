From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] move linux packages out of all-packages
Date: Tue, 18 May 2021 18:52:27 +0000
Message-ID: <123401.c843448537@nixpkgs.nixlore.dev>
In-Reply-To: <123401@nixpkgs.nixlore.dev>
References: <123401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123401#issuecomment-843448537
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should be in good state now.

> I kept the versioned linuxPackages_* and linux_* aliases for backwards compat., but I think they should either be considered deprecated in favor linuxKernel.packages.* and/or generated from these automatically (but I don't know how to that yet; help is very much appreciated here!).

That's the one outstanding question to adress. Do we deprecate these, and keep the existing ones around until they go EOL?
And somewhat orthogonal to that, is there a way to automatically inject them into `pkgs`?
