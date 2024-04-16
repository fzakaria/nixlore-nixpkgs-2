From: "iogrt" <iogrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: prismlauncher: OpenAL fails to initialize, no audio in-game
Date: Tue, 16 Apr 2024 21:53:25 +0000
Message-ID: <206378.c2059979822@nixpkgs.nixlore.dev>
In-Reply-To: <206378@nixpkgs.nixlore.dev>
References: <206378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/206378#issuecomment-2059979822
X-GitHub-Login: iogrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tried all of the above but I've been facing this issue:
```Assertion 'p' failed at ../src/pulse/simple.c:273, function pa_simple_write(). Aborting.```

> This error also occurs without the previous setup... I understand it's a pulseaudio issue. What can I do to solve it?

EDIT: Seems like my `pulseaudio` daemon wasn't actually running somehow. Restarting the system did it.
