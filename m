From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] borgbackup: 1.2.0 -> 1.2.1
Date: Mon, 06 Jun 2022 01:19:19 +0000
Message-ID: <176491.c1146937207@nixpkgs.nixlore.dev>
In-Reply-To: <176491@nixpkgs.nixlore.dev>
References: <176491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176491#issuecomment-1146937207
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It'd be nice if you could add `meta.mainProgram = "borg"` so `nix run nixpkgs#borgbackup` works instead of getting `error: unable to execute '/nix/store/0igmbiz1mjh7f961arvdxy6fxxjiszak-borgbackup-1.2.1/bin/borgbackup': No such file or directory`
