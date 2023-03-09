From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Boot freezes at Starting WPA supplicant
Date: Thu, 09 Mar 2023 06:53:44 +0000
Message-ID: <208881.c1461418513@nixpkgs.nixlore.dev>
In-Reply-To: <208881@nixpkgs.nixlore.dev>
References: <208881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208881#issuecomment-1461418513
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The next thing I tried is disabling some of the services and I thought the problem is on wpa_supplicant since it always freezes at that point. 

I really doubt that: it's just that wpa_supplicant happens to start right before the kernel does modesetting, so it's the last thing you see on the console if something goes wrong.
