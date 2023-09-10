From: "miallo" <miallo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild: add list option to list existing generations
Date: Sun, 10 Sep 2023 12:12:38 +0000
Message-ID: <242926.c1712797897@nixpkgs.nixlore.dev>
In-Reply-To: <242926@nixpkgs.nixlore.dev>
References: <242926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242926#issuecomment-1712797897
X-GitHub-Login: miallo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh! Just found this PR! I had the same issue a long time ago and created something similar: #250501 (it was previously part of #105910 but that had a second feature and was a mess to review, so I created a new MR for this)
I added a bit more information for the individual generations at the cost of code complexity...
Maybe we can simplify my PR a bit with a couple of your ideas :)
