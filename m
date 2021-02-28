From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plasma 5.20.4: bluetooth audio not realiable
Date: Sun, 28 Feb 2021 21:48:26 +0000
Message-ID: <108941.c787529221@nixpkgs.nixlore.dev>
In-Reply-To: <108941@nixpkgs.nixlore.dev>
References: <108941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108941#issuecomment-787529221
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In this instance I managed to fixed it by togging audio devices in configuration

![image](https://user-images.githubusercontent.com/2130305/109434736-fbf5ef00-7a16-11eb-8fe7-8a54c56e3f22.png)

It seems to me that this is some state synchronization issue. I'm not sure if it's specific to how plasma is configured under nixos or not though.
