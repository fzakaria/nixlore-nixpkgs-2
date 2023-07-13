From: "advplyr" <advplyr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] audiobookshelf: init at 2.2.15
Date: Thu, 13 Jul 2023 13:35:42 +0000
Message-ID: <213265.c1634260006@nixpkgs.nixlore.dev>
In-Reply-To: <213265@nixpkgs.nixlore.dev>
References: <213265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213265#issuecomment-1634260006
X-GitHub-Login: advplyr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, heads up the next release coming in a few days is migrating the file-based JSON database to a sqlite database. This branch https://github.com/advplyr/audiobookshelf/tree/sqlite_2 has the working code. 

This is using [node-sqlite3](https://github.com/TryGhost/node-sqlite3). I have tested the Docker images and debian package. I'm happy to discuss this more if you want here or in discord/matrix.
