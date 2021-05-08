From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pull request template: cleanup
Date: Sat, 08 May 2021 23:03:11 +0000
Message-ID: <117537.c835561477@nixpkgs.nixlore.dev>
In-Reply-To: <117537@nixpkgs.nixlore.dev>
References: <117537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117537#issuecomment-835561477
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe we could also add a meta.documentation field in a similar vein.

This sounds like a great idea! That being said, I must say that I currently don't have the bandwidth for pushing an RFC, even though I'd hope for the core idea to be relatively uncontroversial given the improvements in tooling it'd open.

> That sounds a lot like nixpkgs-review to me.

It's actually slightly different, I've worked on it at https://github.com/Ekleog/nixpkgs-check/ ; the difference being that nixpkgs-check is explicitly designed to be run manually (as opposed to nixpkgs-review which automates lots of things); which in turn allows asking the user for questions, running GUI binaries to check them, etc.

This being said, this is getting slightly off-topic for this PR. Maybe we should continue over IRC, email or, for the last point, the issue tracker of nixpkgs-check?
