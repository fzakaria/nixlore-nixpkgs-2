From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: signal-desktop cannot open links in the browser
Date: Tue, 06 Jul 2021 14:14:30 +0000
Message-ID: <124901.c874798349@nixpkgs.nixlore.dev>
In-Reply-To: <124901@nixpkgs.nixlore.dev>
References: <124901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124901#issuecomment-874798349
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If preloading SQLCipher is the issue (which sounds reasonable) then the easiest solution might be to wrap `xdg-open` for Signal-Desktop and either unset `LD_PRELOAD` or remove SQLCipher it. Would be nice if upstream would offer a way to avoid this entire SQLCipher vs. SQLite mess...
