From: "IslandUsurper" <IslandUsurper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lbry: init at 0.48.2
Date: Wed, 02 Dec 2020 19:14:19 +0000
Message-ID: <96368.c737438539@nixpkgs.nixlore.dev>
In-Reply-To: <96368@nixpkgs.nixlore.dev>
References: <96368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96368#issuecomment-737438539
X-GitHub-Login: IslandUsurper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think I can find a better way to run patchelf than with the `|| true` bit. If anyone knows a better way, I'm happy to include it, but other packages, like slack, need to be updated to do that as well.
