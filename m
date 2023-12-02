From: "eddyb" <eddyb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode/vscodium: Random crashes
Date: Sat, 02 Dec 2023 16:00:59 +0000
Message-ID: <237978.c1837189750@nixpkgs.nixlore.dev>
In-Reply-To: <237978@nixpkgs.nixlore.dev>
References: <237978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/237978#issuecomment-1837189750
X-GitHub-Login: eddyb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the upstream issue again, I see a lot of investigation I had missed, esp. in https://github.com/microsoft/vscode/issues/184124#issuecomment-1809401860:
> - Crash due to invalid layer being passed with point focus in the application, refs
https://github.com/electron/electron/issues/39449#issuecomment-1744016027
> - Crash due to window title change
> - Crash when initializing/rebuilding the application menu
> - Crash on closing window with Electron >= 27

But more importantly, there's apparently an Electron issue nowadays tracking these bugs:
- https://github.com/electron/electron/issues/39449
