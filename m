From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python applications propagate python and messes up PATH
Date: Mon, 27 Jun 2022 10:07:18 +0000
Message-ID: <170887.c1167154835@nixpkgs.nixlore.dev>
In-Reply-To: <170887@nixpkgs.nixlore.dev>
References: <170887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170887#issuecomment-1167154835
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> While writing the PR, I wondered if we could not have the propagatedBuildInputs be appended to the PATH rather than prepended ?

What is the motivation for that? So you can override the search path? This would get tricky if you have a tool installed in your profile, and then work with a new version and surprisingly you get the old version from your profile. OTOH, I also think standard environment variables should typically still function.
