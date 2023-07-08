From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unifi does not start in NixOS 23.05
Date: Sat, 08 Jul 2023 20:22:45 +0000
Message-ID: <236293.c1627482431@nixpkgs.nixlore.dev>
In-Reply-To: <236293@nixpkgs.nixlore.dev>
References: <236293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236293#issuecomment-1627482431
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After noticing strange behavior following my upgrade to 23.05, I set `unifiPackage = pkgs.unifi6;`, `mongodbPackage = pkgs.mongodb-4_2;`, and followed the manual mongodb upgrade instructions, and now Unifi seems to be more broken than ever: it opens a socket, but returns "HTTP Status 404 – Not Found" for all requests, and the log files don't seem to get written so I don't have anything else to go on. Mongodb does not seem to be running at all. Help?

Edit: Looks like I just got the permissions wrong on the db, and was looking at an obsolete log file path.
