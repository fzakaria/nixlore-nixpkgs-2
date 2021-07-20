From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/thelounge: private -> public
Date: Tue, 20 Jul 2021 23:16:41 +0000
Message-ID: <129559.c883766757@nixpkgs.nixlore.dev>
In-Reply-To: <129559@nixpkgs.nixlore.dev>
References: <129559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129559#issuecomment-883766757
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I couldn't say for the latter, but yes, upstream sets it public by default, so we should too.

And then, (accidentally) using the default here means it "fails closed", e.g. no one can use the private instance, rather than accidentally making a freely usable public instance.
