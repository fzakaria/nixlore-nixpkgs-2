From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: photoprism: thinks assests location is read-only filesystem
Date: Sun, 05 Mar 2023 15:51:35 +0000
Message-ID: <218061.c1455128979@nixpkgs.nixlore.dev>
In-Reply-To: <218061@nixpkgs.nixlore.dev>
References: <218061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218061#issuecomment-1455128979
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sorry for responding so late. I am currently short on time.
the upload of photos into the GUI was never tested by myself, because I am using syncthing for getting images into photoprism.

I guess the problem comes with:
```
DynamicUser = true;
```
I guess you can create an overlay to set it to `false` and see if it works.
