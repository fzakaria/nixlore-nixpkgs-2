From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 21.11 Feature Freeze
Date: Tue, 09 Nov 2021 17:31:47 +0000
Message-ID: <140168.c964374652@nixpkgs.nixlore.dev>
In-Reply-To: <140168@nixpkgs.nixlore.dev>
References: <140168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140168#issuecomment-964374652
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Synthetica9 Unversioned attributes should always point to the latest release. We have it like this in various other places, too.

Users wanting to stick with Julia 1.0.4 could probably just use the `julia_10` attribute. Can you open a PR doing that, and maybe update the release notes?
