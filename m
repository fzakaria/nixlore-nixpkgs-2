From: "Elinvention" <Elinvention@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pleroma: `pleroma_ctl instance gen` fails due to missing COOKIE file
Date: Sun, 11 Dec 2022 20:29:07 +0000
Message-ID: <170805.c1345649098@nixpkgs.nixlore.dev>
In-Reply-To: <170805@nixpkgs.nixlore.dev>
References: <170805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170805#issuecomment-1345649098
X-GitHub-Login: Elinvention
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I struggled to run database maintenance tasks like `pleroma_ctl database prune_objects`, but I finally found a way to run them: `sudo -u pleroma env RELEASE_COOKIE=/var/lib/pleroma/.cookie pleroma_ctl database prune_objects`. Thanks @lambdadog for pointing me in the right direction.
