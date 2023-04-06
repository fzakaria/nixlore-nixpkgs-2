From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mastodon: Allow configuring sidekiq processes
Date: Thu, 06 Apr 2023 14:34:46 +0000
Message-ID: <202408.c1499166095@nixpkgs.nixlore.dev>
In-Reply-To: <202408@nixpkgs.nixlore.dev>
References: <202408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202408#issuecomment-1499166095
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just added the assertion I wanted to have, ran the two integration tests and merged, as they were green.

Thanks again for your work and the extensive explanations to it, @vivlim. I'm sorry that the review process diminished your motivation. By giving the discussion a second read, I feel like the request for `SyslogIdentifier`'s was really unnecessary, as we haven't even used these before in the module. Should have been a separate PR.

I hope you haven't lost all interest in contributing to the Mastodon module on NixOS, would be glad to review another PR by you or maybe even see you as a maintainer!
