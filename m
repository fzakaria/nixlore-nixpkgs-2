From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] logrotate service enhancements
Date: Sat, 12 Feb 2022 22:54:59 +0000
Message-ID: <159187.c1037550966@nixpkgs.nixlore.dev>
In-Reply-To: <159187@nixpkgs.nixlore.dev>
References: <159187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159187#issuecomment-1037550966
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ju1m thanks for the review!
I didn't think of adding the test to the logrotate package, that makes sense. I've amended the last commit adding tests to also add the passthru.tests, and confirmed `logrotate.tests` runs these.

@aanderse There's one last question pending if we want a convention like `services.nginx.rotateLogs` flag (could just be an alias to `services.logrotate.paths.nginx.enable`), but I guess that can be discussed again elsewhere if the need arises, I'm happy with the current state of the PR. It can wait a few more days though, let's give people some time to have a look :)
