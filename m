From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vim: Fix install phase parallelism and harden against future failures
Date: Mon, 24 Apr 2023 17:05:58 +0000
Message-ID: <227677.c1520534267@nixpkgs.nixlore.dev>
In-Reply-To: <227677@nixpkgs.nixlore.dev>
References: <227677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227677#issuecomment-1520534267
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not 100% sure. Right now there may be issues with some configurations when `cups` is used in NixOS, since a dependency can't be built. So it seems to me this is a relatively major breakage that this fixes. I'm unsure where this sits with the workflow, since sending to `staging` would mean an additional full cycle until the change is done.

I'm leaving the decision of staging vs. staging-next to the peeps actually managing staging/-next.
