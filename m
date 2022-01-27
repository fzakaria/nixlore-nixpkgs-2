From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Screensharing support in Wayland with Chromium/Chrome (tracking issue)
Date: Thu, 27 Jan 2022 14:13:57 +0000
Message-ID: <91218.c1023253139@nixpkgs.nixlore.dev>
In-Reply-To: <91218@nixpkgs.nixlore.dev>
References: <91218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91218#issuecomment-1023253139
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Try `journalctl --user -u pipewire` and maybe turn up the verbosity in the pipewire config, that connection error seems like a good lead.

After `pw-metadata -n settings 0 log.level 10`
[log.txt](https://github.com/NixOS/nixpkgs/files/7951087/log.txt)
