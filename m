From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gtest pkg-config file contains wrong include path
Date: Sat, 17 Oct 2020 15:55:29 +0000
Message-ID: <100834.c711034221@nixpkgs.nixlore.dev>
In-Reply-To: <100834@nixpkgs.nixlore.dev>
References: <100834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100834#issuecomment-711034221
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Occasionally we have issues with pkg-config files and patching.  @danieldk implemented the start of a validatePkgConfig hook in https://github.com/NixOS/nixpkgs/pull/87866.  I'm not sure if it'd catch this particular error, but it'd be great to add and enhance it so we have automation preventing regressions like this in the future.
