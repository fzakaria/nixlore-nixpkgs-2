From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: loslesscut-bin crashes at startup
Date: Thu, 09 Jun 2022 03:24:38 +0000
Message-ID: <176962.c1150626616@nixpkgs.nixlore.dev>
In-Reply-To: <176962@nixpkgs.nixlore.dev>
References: <176962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176962#issuecomment-1150626616
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems to come from a sandboxing feature of Chromium. (LosslessCut is an Electron app, and Electron uses Chromium, IIUC.)

https://chromium.googlesource.com/chromium/src/+/refs/heads/main/docs/linux/sandboxing.md

I'll add the flag when I'm available. Should it be added to both the Linux and the Darwin binary, or just to the former?
