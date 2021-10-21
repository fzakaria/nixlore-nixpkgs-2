From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] discord,discord-ptb,discord-canary: added variant with Wayland support
Date: Thu, 21 Oct 2021 12:13:28 +0000
Message-ID: <142031.c948552809@nixpkgs.nixlore.dev>
In-Reply-To: <142031@nixpkgs.nixlore.dev>
References: <142031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142031#issuecomment-948552809
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me it seems like this doesn't work 100% because when I kill XWayland then Discord crashes (I know great way to test this)

Edit:
Maybe I also did a mistake, anyways for me this crashes with
```
Discord 0.0.16
Starting app.
Starting updater.
[Modules] Modules initializing
[Modules] Distribution: remote
[Modules] Host updates: enabled
[Modules] Module updates: enabled
[Modules] Module install path: /home/moritz/.config/discord/0.0.16/modules
[Modules] Module installed file path: /home/moritz/.config/discord/0.0.16/modules/installed.json
[Modules] Module download path: /home/moritz/.config/discord/0.0.16/modules/pending
[Modules] No updates to install
[Modules] Checking for host updates.
[Modules] Host is up to date.
[Modules] Checking for module updates at https://discord.com/api/modules/stable/versions.json
[Modules] No module updates available.
Cannot exec gzip.
sys_waitpid() for gzip process failed.

Unexpected crash report id length
Failed to get crash dump id.
Report Id: 
[WebContents] crashed (crashed)... reloading
Cannot exec gzip.
sys_waitpid() for gzip process failed.

Unexpected crash report id length
Failed to get crash dump id.
Report Id: 
[WebContents] double crashed (crashed)... RIP =(
```
