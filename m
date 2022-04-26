From: "ethindp" <ethindp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Nuclear: Remove Package
Date: Tue, 26 Apr 2022 16:21:57 +0000
Message-ID: <170283.c1109996255@nixpkgs.nixlore.dev>
In-Reply-To: <170283@nixpkgs.nixlore.dev>
References: <170283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170283#issuecomment-1109996255
X-GitHub-Login: ethindp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@marcan I don't really see how this would be feasible. Something like this is something that has too high of a chance of introducing bias towards an author or group of individuals. Not to mention no other package manager does this. I mean: I get rocking the boat and all, because change is good, but I'm not really sure how this would work without introducing a high risk of users just going "I don't like this author but I want this package in nixpkgs, so I'll just add this warning in here". It would be something we would need to verify, for every package that contains this warning, and that doesn't seem remotely practical given that nixpkgs has the largest collection of packages of any Linux distro (or so I'm told).
Edit: I personally am not in favor of using this package myself, and I have no reason to use it; I have a perfectly good music player (well, I have two, because I have sox) that work just fine for me. Okay... I probably have a bit more than two. But anyway. The authors behavior -- which I couldn't see because of the images but was told that the images did contain slurs -- doesn't make me want to use this package either. I agree that warning people would be nice, I just don't see how it would even work, and I can see so many problems with it. The user bias problem is one: if I dislike or outright hate a project/author, but I add their package in anyway, will there be any verification or checking that the warning is accurate? What happens if someone misuses the warning? Things like that.
