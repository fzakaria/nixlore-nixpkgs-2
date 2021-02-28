From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plasma 5.20.4: bluetooth audio not realiable
Date: Sun, 28 Feb 2021 21:16:52 +0000
Message-ID: <108941.c787524622@nixpkgs.nixlore.dev>
In-Reply-To: <108941@nixpkgs.nixlore.dev>
References: <108941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108941#issuecomment-787524622
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok so it turned up this is not the root of the problem. It seems that for some reason under the plasma switching application output to device is simply not reliable. It gets into some sort of super position where it's not possible to play audio from applications to some output device and switching this using pavucontrol or system settings or using stops working. I was unable to identify why exactly or find any reliable workaround other than use other desktop environment. I'm not sure if this is nixpkgs specific or upstream problem so I'm going to reopen this issue for now.

Speaker test is working correctly but applications can't play from the device.
