From: "allout58" <allout58@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remove log4j 1.x
Date: Tue, 02 Dec 2025 15:07:48 +0000
Message-ID: <199936.c3602521387@nixpkgs.nixlore.dev>
In-Reply-To: <199936@nixpkgs.nixlore.dev>
References: <199936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199936#issuecomment-3602521387
X-GitHub-Login: allout58
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like muCommander shouldn't have that dependency anymore in the current version (1.5.2), as the upstream project removed the dependency on log4j v1 [in this PR](https://github.com/mucommander/mucommander/pull/1085). Not sure why it wouldn't have been removed when the dependencies were updated when the Nix package got updated...
