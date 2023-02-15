From: "nonetrix" <nonetrix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium - NVIDIA - unable to use hardware acceleration on X11.
Date: Wed, 15 Feb 2023 09:26:23 +0000
Message-ID: <209101.c1431006421@nixpkgs.nixlore.dev>
In-Reply-To: <209101@nixpkgs.nixlore.dev>
References: <209101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/209101#issuecomment-1431006421
X-GitHub-Login: nonetrix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hardware acceleration works fine for me on NVIDIA, however I am noticing weird behavior with any Chromium based browser I haven't noticed on any other distro. 

![image](https://user-images.githubusercontent.com/45698918/218987192-726ea3ab-e0d1-4e85-9670-d1f083e34b95.png)

1. Browser scrolling seems to be locked at 60Hz despite me having 165Hz monitor Chromium knows this but refuses to run at above 60Hz
![image](https://user-images.githubusercontent.com/45698918/218987104-9869e741-e07e-40ac-a74d-c5ffe7e06e9d.png)
2. Seems generally less stable it likes to freeze and glitch out at random

The only way I have found to run at above 60Hz is to completely disable vsync in the browser with ```--disable-gpu-vsync --disable-frame-rate-limit```

Also, it's worth noting I have none of these issues with Firefox or Chromium on different distros and this also happens with all forks of Chromium such as Brave, Chromium, Ungoogled-chromium etc. 🤔

Also, I tried killing picom with no luck... Here is my configuration although I really don't think it's the issue
https://github.com/nonetrix/nixdots
