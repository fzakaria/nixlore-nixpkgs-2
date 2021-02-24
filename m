From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plasma 5.20.4: bluetooth audio not realiable
Date: Wed, 24 Feb 2021 17:30:35 +0000
Message-ID: <108941.c785244505@nixpkgs.nixlore.dev>
In-Reply-To: <108941@nixpkgs.nixlore.dev>
References: <108941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108941#issuecomment-785244505
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems I managed to fixed by switching to the profile in System Settings:

![image](https://user-images.githubusercontent.com/2130305/109040546-4ea97100-76ce-11eb-8747-47c8b4754598.png)

It seems that for some reason the detection of profile under plasma selected the wrong one.
