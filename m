From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] thelounge: fix build
Date: Mon, 29 May 2023 14:20:21 +0000
Message-ID: <233511.c1567203065@nixpkgs.nixlore.dev>
In-Reply-To: <233511@nixpkgs.nixlore.dev>
References: <233511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233511#issuecomment-1567203065
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do have this:
```
May 23 16:15:00 amadeus thelounge[108838]: 2023-05-23 14:15:00 [ERROR] Unable to load sqlite3 module. See https://github.com/mapbox/node-sqlite3/wiki/Binaries
May 23 16:15:00 amadeus thelounge[108838]: 2023-05-23 14:15:00 [INFO] The Lounge v4.4.0 (Node.js 18.16.0 on linux x64)
May 23 16:15:00 amadeus thelounge[108838]: 2023-05-23 14:15:00 [INFO] Configuration file: /var/lib/thelounge/config.js
May 23 16:15:01 amadeus thelounge[108838]: 2023-05-23 14:15:01 [INFO] Available at http://127.0.0.1:9000/ in private mode
```

in my systemd logs, FWIW.

@winterqt Thank you for looking into it (and I have no worries, I have backups and all.) :)

It's annoying that upstream didn't make the error fatal… :/
