From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] velero: 1.5.4 -> 1.6.0
Date: Tue, 13 Apr 2021 21:59:13 +0000
Message-ID: <119369.c819080800@nixpkgs.nixlore.dev>
In-Reply-To: <119369@nixpkgs.nixlore.dev>
References: <119369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119369#issuecomment-819080800
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I see a GitSHA in the buildFlagsArray. Shouldn't be set to the commit of the last version ? Looking at the other updates PR, it hasn't been updated. But maybe it should've been ?

Yeah and it should be probably be derived from a variable instead of being in the build instructions and have a comment next to the version number to bump it, too.
