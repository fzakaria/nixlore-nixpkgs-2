From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Nuclear: Remove Package
Date: Sun, 01 May 2022 07:51:43 +0000
Message-ID: <170283.c1114161200@nixpkgs.nixlore.dev>
In-Reply-To: <170283@nixpkgs.nixlore.dev>
References: <170283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170283#issuecomment-1114161200
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> since I think that's the closest nixpkgs has to any concept of endorsement.

I guess «at least we actually expect those to work» could be somewhat stretched as endorsement of channel blocking jobs, but even there it is a stretch. The current state of an entire _Tier-2_ platform (Darwin aka macOS) is more of an uneasy truce than common agreement, and I think for every proposed approach to stdenv there someone keeps the opinion that this approach does not merit full technical endorsement.

> Currently as it stands nixpkgs is closer to the Archlinux Users Repository vs a distros packaging which for a person outside looking inside isn't clear. 

Well, if we take Debian as example, they have packages in `main` where communication with the upstream is clearly not an option and presumably they do not endorse the upstream author's views on Debian project.

Actually, if you consider «can communicate with upstream» a requirement for core dependencies, Nixpkgs is bad for technical reasons: it requires a bit of work to find out _who_ is even actually up to date about the question you are interested in. It might be the person who is not the last contributor, the last merger, nor the listed maintainer of the package. This is even coming from the same reasons as Nixpkgs being effectively unable to even have global positions on most questions.
