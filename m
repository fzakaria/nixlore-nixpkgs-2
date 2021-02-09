From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: spacefm crashes on start
Date: Tue, 09 Feb 2021 08:57:11 +0000
Message-ID: <107242.c775777441@nixpkgs.nixlore.dev>
In-Reply-To: <107242@nixpkgs.nixlore.dev>
References: <107242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107242#issuecomment-775777441
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Question: this is an upstream known bug. Should I close this issue? (I don't know what the protocol is in this case)

I am not sure. Maybe we can at least improve something here? Change the description to call out that this does not work with wayland for example? Patch it that it fails gracefully with an explanatory message when not run under X11?

Then, it seems the project is also not really maintained anymore. Maybe it's time to let it go?
