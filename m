From: "newAM" <newAM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/github-runner: add support for ephemeral and PAT registrations
Date: Fri, 22 Jul 2022 15:00:26 +0000
Message-ID: <182189.c1192662730@nixpkgs.nixlore.dev>
In-Reply-To: <182189@nixpkgs.nixlore.dev>
References: <182189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182189#issuecomment-1192662730
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for testing! Yes, this should continue to work. Did you just set `services.github-runner.ephemeral = true`?

This was not set.  Tried it again with a fresh registration token and it works now :thinking: 
Not reproducible so I'm happy!
