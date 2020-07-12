From: "Algram" <Algram@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openrazer daemon stopped working
Date: Sun, 12 Jul 2020 07:29:08 +0000
Message-ID: <92959.c657186179@nixpkgs.nixlore.dev>
In-Reply-To: <92959@nixpkgs.nixlore.dev>
References: <92959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/92959#issuecomment-657186179
X-GitHub-Login: Algram
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Edit: I think I found something:
![image](https://user-images.githubusercontent.com/5053729/87241309-219b9d00-c422-11ea-8ef1-0f9d84f30e90.png)

After adding the `plugdev` group to my user and restarting, I get the following log:
![image](https://user-images.githubusercontent.com/5053729/87241468-bf439c00-c423-11ea-9d0c-62b164d6df5d.png)

The daemon is still not available though. The next error I am seeing now is this one:
![image](https://user-images.githubusercontent.com/5053729/87241474-cec2e500-c423-11ea-8307-318e991199ad.png)
