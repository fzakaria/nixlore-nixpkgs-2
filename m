From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hackage2nix: Split configuration, auto disable hydra builds
Date: Wed, 05 May 2021 21:25:59 +0000
Message-ID: <121839.c833018003@nixpkgs.nixlore.dev>
In-Reply-To: <121839@nixpkgs.nixlore.dev>
References: <121839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121839#issuecomment-833018003
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the feeling that the prudent way would be to put the update of the broken-dependencies.yaml in an extra script that only branch-maintainers need to run once in a while.

Incurring 60 more seconds of waiting on every contributor might be a bit much.
