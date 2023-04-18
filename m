From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python310Packages.openmm
Date: Tue, 18 Apr 2023 21:44:23 +0000
Message-ID: <226895.c1513829186@nixpkgs.nixlore.dev>
In-Reply-To: <226895@nixpkgs.nixlore.dev>
References: <226895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226895#issuecomment-1513829186
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep, this is a problem that was introduced in many packages but has already been reverted in staging-next. The issue is described here https://github.com/NixOS/nixpkgs/pull/225220 and you can follow the progress of this PR reaching master here https://nixpk.gs/pr-tracker.html?pr=225220.

I've just built OpenMM in the current staging-next (ec879c71aa41065af101d1cce61966417e8d53c9) and it works fine there, again. Should soon resolve itself automagically.
