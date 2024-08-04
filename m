From: "arkimium" <arkimium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cutefish dektop
Date: Sun, 04 Aug 2024 07:14:59 +0000
Message-ID: <131282.c2267382615@nixpkgs.nixlore.dev>
In-Reply-To: <131282@nixpkgs.nixlore.dev>
References: <131282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/131282#issuecomment-2267382615
X-GitHub-Login: arkimium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think the last stage is to build it on ourselve's host.

Look at the trace message.

![751cc3c0-cb75-46b5-a5c6-76153cb99444.jpg](https://github.com/user-attachments/assets/1ab96b0b-95fe-4393-a4a0-f8021909f39c)

Failed to build on my current system (**NixOS 24.11 Vicuña unstable**). There a software called `c-ares` in Version 1.17.2, the official, C-ARES Project, may deleted the old archive from the download links. So it cannot fetch the software and led to the builder crushed. It just mentioned that Since NixOS 21.X, **Cutefish DE is no longer supported and be sunsetted.** Thanks for developers support! So this may be the last time we see Cutefish worked on NixOS in 2022, the last goodbye for Cutefish.

P.S. Cutefish now is not be supported on Arch Linux though, it was supported and showed on `archinstall` in early 2024. But in the version of Linux Kernel V6.10, it doesn't appear in it. Debian now seemed to be the last G./L. distro that supported this DE.

#### _Say goodbye to Cutefish DE._
