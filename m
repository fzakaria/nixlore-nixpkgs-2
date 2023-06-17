From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `element-desktop`: config.json is ignored
Date: Sat, 17 Jun 2023 19:48:31 +0000
Message-ID: <222924.c1595845331@nixpkgs.nixlore.dev>
In-Reply-To: <222924@nixpkgs.nixlore.dev>
References: <222924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222924#issuecomment-1595845331
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ok, I hate it https://github.com/vector-im/element-desktop/blob/develop/element.io/release/config.json
who tf thought this would be a good idea (to have multiple names for the same config entry, and one of them works and the other doesn't... depending on who-knows-what idk)

```
/nix/store/lgajzaqah17whsfsw5p4s49d5jqzp5aj-element-desktop-1.11.31/share/element/electron/element.io/release/config.json
19:    "showLabsSettings": false,

/nix/store/lgajzaqah17whsfsw5p4s49d5jqzp5aj-element-desktop-1.11.31/share/element/electron/element.io/nightly/config.json
16:    "showLabsSettings": true,
```
