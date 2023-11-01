From: "AleXoundOS" <AleXoundOS@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: factorio: unable to run the campaign
Date: Wed, 01 Nov 2023 03:42:28 +0000
Message-ID: <91409.c1788360086@nixpkgs.nixlore.dev>
In-Reply-To: <91409@nixpkgs.nixlore.dev>
References: <91409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91409#issuecomment-1788360086
X-GitHub-Login: AleXoundOS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another variant might be to run a bash script with [`inotifywait`](https://unix.stackexchange.com/questions/323901/how-to-use-inotifywait-to-watch-a-directory-for-creation-of-files-of-a-specific) in parallel. `inotifywait` will wait till new file creation event to trigger `chmod`.
