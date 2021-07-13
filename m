From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] plausible: init at 1.3.0
Date: Tue, 13 Jul 2021 13:12:50 +0000
Message-ID: <124055.c879076376@nixpkgs.nixlore.dev>
In-Reply-To: <124055@nixpkgs.nixlore.dev>
References: <124055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124055#issuecomment-879076376
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I love this conversation!
I originally had some problems with DynamicUser for the backup. I ended up creating another User for backup and granting all priviledges on db for it.
I don't really like having to create another user and granting all priviledges. Is there some other black magic command from systemd that has something for that?
Or do you guys also have another user for backups on production?
(I use a systemd-timer, with a simple shell script that basically dumps the db, gathers other files like uploads and the likes and borgbackup it to a remote)
