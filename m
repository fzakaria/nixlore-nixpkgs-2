From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-21.11] matrix-synapse: 1.53.0 -> 1.54.0
Date: Tue, 08 Mar 2022 19:12:05 +0000
Message-ID: <163350.c1062112688@nixpkgs.nixlore.dev>
In-Reply-To: <163350@nixpkgs.nixlore.dev>
References: <163350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163350#issuecomment-1062112688
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tests were broken since 1.53.0 (https://github.com/NixOS/nixpkgs/pull/161567) when the webclient was removed. @ajs124 @jonringer 

Preparing a module change that removes `webclient` from the default listener now.
