From: "kimat" <kimat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Espanso doesn't run properly
Date: Wed, 11 Aug 2021 15:31:45 +0000
Message-ID: <133107.c896927458@nixpkgs.nixlore.dev>
In-Reply-To: <133107@nixpkgs.nixlore.dev>
References: <133107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/133107#issuecomment-896927458
X-GitHub-Login: kimat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
авг 08 12:19:17 mi espanso[1587]: Error: 'notify-send' command is needed for espanso to work correctly, please install it.
авг 08 12:19:17 mi espanso[1587]: Error: 'xclip' command is needed for espanso to work correctly, please install it.
```

Based on your journalctl output, this is should now be fixed on unstable (or unstable small) where https://github.com/NixOS/nixpkgs/pull/126874 was merged
