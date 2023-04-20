From: "Zahrun" <Zahrun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tutanota: unexpected error
Date: Thu, 20 Apr 2023 14:12:23 +0000
Message-ID: <221379.c1516404531@nixpkgs.nixlore.dev>
In-Reply-To: <221379@nixpkgs.nixlore.dev>
References: <221379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221379#issuecomment-1516404531
X-GitHub-Login: Zahrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hum interesting. There seem to be many different errors (1950 lines with "error:". I think the relevant ones are:
```
     40342:	/nix/store/59syw33qiy276nsb24dj3ci4b7ywz4y8-tutanota-desktop-3.110.0/share/tutanota-desktop/resources/app.asar.unpacked/desktop/better_sqlite3.node: error: symbol lookup error: undefined symbol: node_register_module_v114 (fatal)
     40342:	/nix/store/59syw33qiy276nsb24dj3ci4b7ywz4y8-tutanota-desktop-3.110.0/share/tutanota-desktop/resources/app.asar.unpacked/desktop/better_sqlite3.node: error: symbol lookup error: undefined symbol: node_register_module_v114 (fatal)
     40342:	/nix/store/59syw33qiy276nsb24dj3ci4b7ywz4y8-tutanota-desktop-3.110.0/share/tutanota-desktop/resources/app.asar.unpacked/desktop/better_sqlite3.node: error: symbol lookup error: undefined symbol: napi_register_module_v1 (fatal)
```
[log.txt](https://github.com/NixOS/nixpkgs/files/11287095/log.txt)
