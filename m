From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Udev keyboard remapping: ExtraHwdb does not work anymore?
Date: Tue, 26 Jul 2022 22:00:12 +0000
Message-ID: <182966.c1196024219@nixpkgs.nixlore.dev>
In-Reply-To: <182966@nixpkgs.nixlore.dev>
References: <182966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182966#issuecomment-1196024219
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well it seems that the evdev has not changed:

![image](https://user-images.githubusercontent.com/2164118/181118952-40284bc4-bb24-415b-a8be-171e6d414fcf.png)

Regarding xkb, I heard that xkb can't specify a rule specific to a specific device so it may not be good enough for my case, and some people reported conflicts with the Chinese layout in the above link. Also, I guess for some usecases (inputs not related to keyboards like foot pedals maybe?) udev mapping may be unavoidable (but I'm not an expert).

In any case this bug should be solved (either by fixing it, by documenting that it's broken… or by realizing that I did something stupid ^^).
