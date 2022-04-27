From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pantheon: user accounts settings are missing from system settings
Date: Wed, 27 Apr 2022 03:25:30 +0000
Message-ID: <170461.c1110492689@nixpkgs.nixlore.dev>
In-Reply-To: <170461@nixpkgs.nixlore.dev>
References: <170461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170461#issuecomment-1110492689
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! [switchboard-plug-useraccounts](https://github.com/elementary/switchboard-plug-useraccounts) is not packaged on NixOS yet since most users manage users in a declarative way. But anyway I am tracking the packaging issue [here](https://github.com/NixOS/nixpkgs/issues/58161), this plug requires some patching to make it actually work and I don't have time to figure it out yet (sorry for that :crying_cat_face:).

To change user profile picture, you can create the file `/var/lib/AccountsService/icons/yourusername` as your profile picture, then edit `/var/lib/AccountsService/users/yourusername`:
```
[User]
Icon=/var/lib/AccountsService/icons/yourusername
```
https://user-images.githubusercontent.com/20080233/165433192-2f6ed761-23f6-43ef-b290-c25b4d085f33.png
