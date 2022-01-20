From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 'Teamviewer' terminated by Segmentation fault (core dumped)
Date: Thu, 20 Jan 2022 01:09:11 +0000
Message-ID: <151784.c1017018120@nixpkgs.nixlore.dev>
In-Reply-To: <151784@nixpkgs.nixlore.dev>
References: <151784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151784#issuecomment-1017018120
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I confirm **the audio disable workaround works fine**.
Before establishing a connection, from the computer that connects to nixos (in my case the Windows computer) Uncheck the *Extras -> Options -> Remote control ->  Play computer sound and music* checkbox:

![image](https://user-images.githubusercontent.com/4611077/150243627-eea87e9f-96e0-4db9-94ee-435714ce5332.png)

It **really needs to be disabled on the computer that connects** and **not on the target nixos**.
