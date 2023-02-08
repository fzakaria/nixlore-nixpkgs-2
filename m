From: "jvanbruegge" <jvanbruegge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] audiobookshelf: init at 2.2.15
Date: Wed, 08 Feb 2023 19:48:47 +0000
Message-ID: <213265.c1423156006@nixpkgs.nixlore.dev>
In-Reply-To: <213265@nixpkgs.nixlore.dev>
References: <213265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213265#issuecomment-1423156006
X-GitHub-Login: jvanbruegge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No I did not see that, which is weird because I did use the github search to see if it was already being packaged.

I've done the same as you now for the package, even though that means that it cannot have an update-script any more. (There is no option that simulates --only-production in prefetch-npm-deps).

I also updated audiobookshelf to the newest version (2.2.14).

Could you retarget your branch to this PR and add the service and tests in a seperate commit? I want to keep the wrapper from this PR because I want to run it without the nixos module and without a config file later on.

@SuperSandro2000 I have addressed all your comments
