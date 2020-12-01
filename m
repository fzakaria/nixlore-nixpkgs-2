From: "cirno-999" <cirno-999@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Teamviewer: desktop file not working
Date: Tue, 01 Dec 2020 18:02:22 +0000
Message-ID: <105094.c736722153@nixpkgs.nixlore.dev>
In-Reply-To: <105094@nixpkgs.nixlore.dev>
References: <105094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105094#issuecomment-736722153
X-GitHub-Login: cirno-999
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I got it:
```
[cirno@berlin:~]$ kioclient5 exec /nix/store/x36gdvxg2wsmnmz0qa7phy2x62f6kmlk-teamviewer-15.8.3/share/applications/com.teamviewer.TeamViewer.desktop

[cirno@berlin:~]$
Init...
CheckCPU: SSE2 support: yes
Checking setup...
Launching TeamViewer ...
Launching TeamViewer GUI ...
```
no core dump or anything. (just stuck)
