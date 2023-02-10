From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ruby: 2.7.6 -> 2.7.7, 3.0.4 -> 3.0.5, 3.1.2 -> 3.1.3
Date: Fri, 10 Feb 2023 16:20:44 +0000
Message-ID: <215582.c1426041879@nixpkgs.nixlore.dev>
In-Reply-To: <215582@nixpkgs.nixlore.dev>
References: <215582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215582#issuecomment-1426041879
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There was exactly one gem that had produced a Makefile log that referenced some runtime paths. The build didn't seem to fail so I am currently assuming the log file was produced out of accidental verbosity. 

I've modified the derivation to remove runtime references from mkmf.log files in the gems directory and that does make all 3 Ruby versions build successfully on my Mac.
