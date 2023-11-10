From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nushell: enable automatic plugins registration
Date: Fri, 10 Nov 2023 21:41:55 +0000
Message-ID: <254250.c1806473625@nixpkgs.nixlore.dev>
In-Reply-To: <254250@nixpkgs.nixlore.dev>
References: <254250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254250#issuecomment-1806473625
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm still not sure I see your use case.

I started with previous version of nushell. Now after an update, I get:
```
   ╭─[/Users/viraptor/Library/Application Support/nushell/plugin.nu:1:1]
 1 │ register /nix/store/7bly0jm9hjd288qf2ghrnv4xlpdis9kn-nushell_plugin_formats-0.84.0/bin/nu_plugin_formats  {
   · ────┬───
   ·     ╰── unable to deserialize signature: missing field `val` at line 142 column 9
 2 │   "sig": {
   ╰────
```
Even though the new plugins are installed.
If I switch between versions, the `extraConfig` part will not help - it will still point to only one version of the plugins, not the version-specific config.
