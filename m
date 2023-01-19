From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Lower than expected battery life on NixOS
Date: Thu, 19 Jan 2023 01:21:46 +0000
Message-ID: <211345.c1396320979@nixpkgs.nixlore.dev>
In-Reply-To: <211345@nixpkgs.nixlore.dev>
References: <211345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211345#issuecomment-1396320979
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that I may have found the culprit on my current device:

```
Power est.              Usage       Events/s    Category       Description
  13.3 W    100.0%                      Device         USB device: HD User Facing (SunplusIT Inc)
```

13.3 *just* for the camera seems more than a little excessive....
