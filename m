From: "marcusramberg" <marcusramberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Lemmy 0.17.3 crashes with "Couldn't run DB Migrations"
Date: Fri, 09 Jun 2023 20:34:00 +0000
Message-ID: <236890.c1585096736@nixpkgs.nixlore.dev>
In-Reply-To: <236890@nixpkgs.nixlore.dev>
References: <236890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236890#issuecomment-1585096736
X-GitHub-Login: marcusramberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matejc check the postgresql log, are you getting permissions errors there? Unfortunately lemmy is eating the actual error message here. It seems to be fixed in main tho (so we see 'Couldn't run DB Migrations' rather than 'Couldn't run DB Migrations: {e}'
