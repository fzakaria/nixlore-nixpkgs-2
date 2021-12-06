From: "tommy4st" <tommy4st@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gnome files "trash:///" Operation not supported
Date: Mon, 06 Dec 2021 11:39:46 +0000
Message-ID: <140860.c986695997@nixpkgs.nixlore.dev>
In-Reply-To: <140860@nixpkgs.nixlore.dev>
References: <140860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140860#issuecomment-986695997
X-GitHub-Login: tommy4st
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not limited to trash, but to all GVFS protocols like smb, sftp, dav or even ftp.

![image](https://user-images.githubusercontent.com/2656837/144838948-3ef21da7-228d-49fd-a4d2-a9138018fccb.png)

I already tried the following:
- update everything
- switch from unstable to 21.11
- switch from fish to bash as default shell
- override gvfs with gnomeSupport = true;

Could it be related to #89542 ?
