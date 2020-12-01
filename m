From: "cirno-999" <cirno-999@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Teamviewer: desktop file not working
Date: Tue, 01 Dec 2020 17:57:30 +0000
Message-ID: <105094.c736719525@nixpkgs.nixlore.dev>
In-Reply-To: <105094@nixpkgs.nixlore.dev>
References: <105094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105094#issuecomment-736719525
X-GitHub-Login: cirno-999
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `gtk-launch teamviewer` should try to run the desktop file and thus give you a "true" crash log. (Maybe KDE has some equivalent command to `gtk-launch`. Maybe replace `teamviewer` with `com.teamviewer.TeamViewer`.)
> 
> Please paste that log in here. If that log says a core dump, please paste that as well.

```
[cirno@berlin:~]$ kde-open5 com.teamviewer.TeamViewer
kf.kio.widgets: KRun(0x1b9feb0) ERROR (stat): 114   "Unknown host com.teamviewer.teamviewer: Host not found"

[cirno@berlin:~]$ kde-open5 teamviewer
kf.kio.widgets: KRun(0x1be0050) ERROR (stat): 114   "Unknown host teamviewer: Host not found"

[cirno@berlin:~]$ xdg-open com.teamviewer.TeamViewer
kf.kio.widgets: KRun(0x178f7e0) ERROR (stat): 114   "Unknown host com.teamviewer.teamviewer: Host not found"
Aborting aboutToFinish handling.

[cirno@berlin:~]$ xdg-open teamviewer
kf.kio.widgets: KRun(0x23ead10) ERROR (stat): 114   "Unknown host teamviewer: Host not found"
Aborting aboutToFinish handling.
```
