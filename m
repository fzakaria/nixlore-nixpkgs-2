From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Teamviewer: desktop file not working
Date: Sun, 29 Nov 2020 21:40:46 +0000
Message-ID: <105094.c735462667@nixpkgs.nixlore.dev>
In-Reply-To: <105094@nixpkgs.nixlore.dev>
References: <105094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105094#issuecomment-735462667
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`gtk-launch teamviewer` should try to run the desktop file and thus give you a "true" crash log. (Maybe KDE has some equivalent command to `gtk-launch`. Maybe replace `teamviewer` with `com.teamviewer.TeamViewer`.)

Please paste that log in here. If that log says a core dump, please paste that as well.
