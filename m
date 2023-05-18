From: "1sixth" <1sixth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Thunderbird crashes on startup if hardware acceleration is enabled
Date: Thu, 18 May 2023 16:47:32 +0000
Message-ID: <231347.c1553332729@nixpkgs.nixlore.dev>
In-Reply-To: <231347@nixpkgs.nixlore.dev>
References: <231347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/231347#issuecomment-1553332729
X-GitHub-Login: 1sixth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My guess is Nvidia. I have the exact same issue on a hybrid device, where thunderbird and firefox esr will crash upon being launched with nvidia-offload.

I'm also using a hybrid device. `firefox-esr` and `thunderbird` start working again after ditching NVIDIA driver.
