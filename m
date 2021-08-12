From: "mdevlamynck" <mdevlamynck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cutefish dektop
Date: Thu, 12 Aug 2021 15:45:18 +0000
Message-ID: <131282.c897748481@nixpkgs.nixlore.dev>
In-Reply-To: <131282@nixpkgs.nixlore.dev>
References: <131282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/131282#issuecomment-897748481
X-GitHub-Login: mdevlamynck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Testing on my laptop, it starts!
![Screenshot_20210812_172715](https://user-images.githubusercontent.com/4378377/129224932-97d43671-3bde-4165-b29e-89ccb177240f.png)

~~The launcher doesn't find any applications though, so I can't do anything other than opening the system settings app. It seems to be looking for apps in `/usr/share/applications`, I'm not sure how to nixify that. The filemanager does something similar and I guess that's why "open in a terminal" does not work either.~~
Edit: patching `/usr/share` with `/run/current-system/sw/share` seems to fix it, now the launcher finds applications and can start them and "open in a terminal" works. 

If you test on your machine I'd advice creating a new user and only login using cutefish with this user to avoid messing your current desktop settings.
