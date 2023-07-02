From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: zenity (cross-compilation to aarch64-linux)
Date: Sun, 02 Jul 2023 11:45:41 +0000
Message-ID: <238440.c1616616702@nixpkgs.nixlore.dev>
In-Reply-To: <238440@nixpkgs.nixlore.dev>
References: <238440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/238440#issuecomment-1616616702
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@avnik sorry for lack of communication

I can indeed reproduce the issue. Good/bad news is that it affects other packages as well. I also dont know whats causing apart from the fact that something is pulling in x86 dependency. I am currently bisecting a range of commits that also has 2 other falures, so I am not sure what the result will be. I'll post here as soon as I find out
