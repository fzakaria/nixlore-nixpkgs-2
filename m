From: "yeus" <yeus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: yed: cannot build derivation "cannot find zipfile directory"
Date: Mon, 10 Feb 2025 05:57:29 +0000
Message-ID: <107756.c2646987578@nixpkgs.nixlore.dev>
In-Reply-To: <107756@nixpkgs.nixlore.dev>
References: <107756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107756#issuecomment-2646987578
X-GitHub-Login: yeus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

little update:

I checked their webpage and as soon as yed published a new version of their software, they remove the download ink for the old software which then forwards to their homepage. Thats why nix complains about "not a zip file". Its probably just the html or something like that from the yed homepage.


@abbradar is there a way to make this more future proof?  Like add an explicit version number to the package we can use to adapt the download link or something like that?
