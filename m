From: "yannickloth" <yannickloth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add a package for SoftMaker Office 2018
Date: Fri, 28 May 2021 14:07:22 +0000
Message-ID: <124592.c850444576@nixpkgs.nixlore.dev>
In-Reply-To: <124592@nixpkgs.nixlore.dev>
References: <124592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124592#issuecomment-850444576
X-GitHub-Login: yannickloth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK I understand your points.

I think that the fact that users buy a license for a specific edition sort of changes what should be considered a package, if the goal is of course to help the users (I don't know what's higher priority between maintenance ease and user friendliness in the eyes of the maintainers): a package should be related to a specific edition.

It's really this licensing constraint that changes the way the package is used and makes it different from most other packages.

Now, I think that it's obvious that previous editions won't be updated anymore and thus the related packages won't need any maintenance effort once created.
