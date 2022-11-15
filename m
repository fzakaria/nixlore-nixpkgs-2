From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pocket-casts fails to build due to out of date electron
Date: Tue, 15 Nov 2022 21:18:33 +0000
Message-ID: <175999.c1315875982@nixpkgs.nixlore.dev>
In-Reply-To: <175999@nixpkgs.nixlore.dev>
References: <175999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175999#issuecomment-1315875982
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Got it. I had to edit the `postInstall` to reflect the new changes, and it contained some edits to the desktop file. So it makes sense the default logo is being used here. Luckily the complicated part is fixed.

EDIT: Never mind, it is working as intended. The file at `$out/share/pixmaps` contains the exact icon, as shown below:
![image](https://user-images.githubusercontent.com/8378365/202028000-4748e080-2062-4c08-aef2-7544b7b223bc.png)

This is more of a package not including the original Pocket Casts icon on the `share` dir. I will replace it with the original icon that is on the resources.
