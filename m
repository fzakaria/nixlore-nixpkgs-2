From: "uvNikita" <uvNikita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: webex: application doesn't start after some reboots
Date: Fri, 15 Sep 2023 07:02:42 +0000
Message-ID: <254950.c1720778740@nixpkgs.nixlore.dev>
In-Reply-To: <254950@nixpkgs.nixlore.dev>
References: <254950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/254950#issuecomment-1720778740
X-GitHub-Login: uvNikita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I know there is a problem with startup when the client tries to self-update and downloads new version into `~/.local/share/WebexLauncher`.

Can you try deleting this folder and starting the client again? 

```bash
$ rm -rf ~/.local/share/WebexLauncher
```
