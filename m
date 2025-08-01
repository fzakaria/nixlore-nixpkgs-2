From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/prosody: add config check option
Date: Fri, 01 Aug 2025 02:19:05 +0000
Message-ID: <260551.c3141937882@nixpkgs.nixlore.dev>
In-Reply-To: <260551@nixpkgs.nixlore.dev>
References: <260551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260551#issuecomment-3141937882
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Going to merge this as I tested it extensively locally and it works very well to find runtime issues before deploying.

```
prosody.cfg.lua-checked>
prosody.cfg.lua-checked>
prosody.cfg.lua-checked> **************************
prosody.cfg.lua-checked> A problem occurred while reading the config file ./prosody.cfg.lua
prosody.cfg.lua-checked>
prosody.cfg.lua-checked> Error: Host "jabber.c3d2.de" clashes with previously defined http_file_share Component "jabber.c3d2.de", for services use a sub-domain like conference.jabber.c3d2.de
prosody.cfg.lua-checked>
prosody.cfg.lua-checked> More help on configuring Prosody can be found at https://prosody.im/doc/configure
prosody.cfg.lua-checked> Good luck!
prosody.cfg.lua-checked> **************************
prosody.cfg.lua-checked>
```

If there are any issue, please let me know.
