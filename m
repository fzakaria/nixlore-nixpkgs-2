From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] php: Drop PHP 7.4
Date: Fri, 22 Jul 2022 18:37:38 +0000
Message-ID: <174555.c1192840625@nixpkgs.nixlore.dev>
In-Reply-To: <174555@nixpkgs.nixlore.dev>
References: <174555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174555#issuecomment-1192840625
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Feel like dropping 7.4 completely was as little early, the 22.11 cycle doesn't branch off for another 3 months. 

Many downstream php projects are usually very slow to adopt a new version of php. Arcanist (which admittedly is no longer officially maintained) has [very little desire to fully fix php 8 compatibility](https://secure.phabricator.com/T13588)
