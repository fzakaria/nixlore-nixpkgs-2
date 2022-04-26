From: "hqurve" <hqurve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kalendar: Icon theme "breeze" not found.
Date: Tue, 26 Apr 2022 10:56:01 +0000
Message-ID: <170352.c1109651390@nixpkgs.nixlore.dev>
In-Reply-To: <170352@nixpkgs.nixlore.dev>
References: <170352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170352#issuecomment-1109651390
X-GitHub-Login: hqurve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Likely, the missing breeze icons is a red herring for the segmentation fault. You may have ran an older version of kalendar and the qmlcache needs to be updated (this should have been fixed according to one of the developers on the matrix channel). As stated here https://github.com/NixOS/nixpkgs/pull/153084 you could try delete ~/.cache/KDE/kalendar. If this works and everything looks normal, great!

If icons are missing or it still doesnt work, could you try adding breeze-icons to your system packages? I am not too sure if icons should be wrapped into the executable...

Also, what are you currently using? A desktop environment eg kde or gnome, or just a wm?
