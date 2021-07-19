From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: AppImage-run segfaults on LittleWeeb (problem with electron-based appimages?)
Date: Mon, 19 Jul 2021 19:25:31 +0000
Message-ID: <109576.c882799790@nixpkgs.nixlore.dev>
In-Reply-To: <109576@nixpkgs.nixlore.dev>
References: <109576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109576#issuecomment-882799790
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still interested (can confirm the issue is still there):

```
$ wget https://github.com/littleweeb/Desktop/releases/download/v0.4.0_linux/LittleWeeb-0.4.0.303.AppImage
$ appimage-run LittleWeeb-0.4.0.303.AppImage 
LittleWeeb-0.4.0.303.AppImage installed in /home/leo/.cache/appimage-run/e76971bc65ab44285776e178b26f7b7872412ee0ec495ff204c13cb1fe091a35
Segmentation fault (core dumped)
```
