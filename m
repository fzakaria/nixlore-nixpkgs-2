From: "yswtrue" <yswtrue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Android Studio can't run emulators
Date: Sat, 11 Feb 2023 19:20:00 +0000
Message-ID: <214817.c1426858095@nixpkgs.nixlore.dev>
In-Reply-To: <214817@nixpkgs.nixlore.dev>
References: <214817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214817#issuecomment-1426858095
X-GitHub-Login: yswtrue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have also set `systemd.enableUnifiedCgroupHierarchy = false`
and there is `/dev/kvm` and my user is in `kvm` group.
![image](https://user-images.githubusercontent.com/1270490/218276941-e8d0e4e7-67c3-4f4e-8d33-dbea8a24f977.png)

and I can run emulator in `Virtual Machine Manager`
![image](https://user-images.githubusercontent.com/1270490/218277113-20db1026-9468-40ac-96f5-9913af77899d.png)

but in android-studio there is no `kvm` group
![image](https://user-images.githubusercontent.com/1270490/218277019-d3578190-569c-439e-8297-31280dc89176.png)
