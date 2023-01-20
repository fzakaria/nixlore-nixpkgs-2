From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.flask-babel: 2.0.0 -> 3.0.0
Date: Fri, 20 Jan 2023 06:31:59 +0000
Message-ID: <211654.c1397975325@nixpkgs.nixlore.dev>
In-Reply-To: <211654@nixpkgs.nixlore.dev>
References: <211654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211654#issuecomment-1397975325
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ofBorg tagged me, so: Since Sage 9.2, we no longer ship the deprecated sagenb package, and therefore a bunch of flask-* dependencies are no longer required by Sage. This is also the case for flask-babel. I will submit a clean-up PR to remove the Sage team from the maintainer list of those packages later, but feel free to remove `teams.sage.members` from the maintainers list if you'd like.
