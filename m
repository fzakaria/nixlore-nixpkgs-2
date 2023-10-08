From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/oci-containers: add labels option
Date: Sun, 08 Oct 2023 06:06:02 +0000
Message-ID: <259240.c1751932131@nixpkgs.nixlore.dev>
In-Reply-To: <259240@nixpkgs.nixlore.dev>
References: <259240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259240#issuecomment-1751932131
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And I realize I'm removing some of the benefits of that you mentioned with this proposal; what we _still_ get even with this simplicity is some kind of merge safety where duplicate keys across different modules/imports will resolve in a sensible way, rather than just being concat'ed to a list. If you think that isn't worth it, there might still be a case for the list-based method. :)
