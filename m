From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix setbfree UI
Date: Wed, 29 Mar 2023 07:18:38 +0000
Message-ID: <223070.c1488068922@nixpkgs.nixlore.dev>
In-Reply-To: <223070@nixpkgs.nixlore.dev>
References: <223070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223070#issuecomment-1488068922
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the fix!

I'd suggest using `substituteInPlace` instead of `sed` because it warns when substitution does not happen; and I'd like to add an installCheckPhase that checks that setBfree was built with UI: #223707
