From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [security/acme] Enabling OCSP Must-Staple causes Lego to fail
Date: Tue, 06 Oct 2020 13:29:08 +0000
Message-ID: <99584.c704269344@nixpkgs.nixlore.dev>
In-Reply-To: <99584@nixpkgs.nixlore.dev>
References: <99584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99584#issuecomment-704269344
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the report :) It appears that the --must-staple option is common to both "run" and "renew" modes, but is not _actually_ a common option that can be specified before the mode. I'll get a PR ready for this.
