From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdeApplications uses qt514 by default while all-packages.nix uses qt515, causing incompatibilites
Date: Wed, 28 Oct 2020 13:18:25 +0000
Message-ID: <100707.c717926410@nixpkgs.nixlore.dev>
In-Reply-To: <100707@nixpkgs.nixlore.dev>
References: <100707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100707#issuecomment-717926410
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jmercouris & @Congrav1ty the fix for the issue is #101369 . We'd appreciate your help in testing it. Don't run `nixpkgs-review` on it, as it will take a long time to build all new attributes, but you can build your own system with it and hopefully report to us if you experience any issues.

If you also see some packages on the list of packages in the 1st comment, that you are sure to be working with the PR, it'd be helpful to list them for us, so we can mark them as good. As I said in my last comment there, I'm rather sure most packages should be OK, but I'm just not sure. (I'm a Gnome user).
