From: "meditans" <meditans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RFP: Video DownloadHelper Companion App (vdhcoapp)
Date: Sun, 27 Mar 2022 16:41:30 +0000
Message-ID: <112046.c1079967406@nixpkgs.nixlore.dev>
In-Reply-To: <112046@nixpkgs.nixlore.dev>
References: <112046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112046#issuecomment-1079967406
X-GitHub-Login: meditans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@haizaar @WolfangAukang can the NUR package be used on pure nixos given that the manifest should live under `/lib`?
After installation and
```
path/to/net.downloadhelper.coapp install --user
```
I still can't trick firefox into recognizing the plugin.

EDIT: it's entirely possible that it's due to the fact that I install firefox via `wrapFirefox`, since I can use the plugin from chromium
