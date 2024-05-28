From: "workflow" <workflow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Audio Support for Dell XPS 17 9700
Date: Tue, 28 May 2024 22:06:30 +0000
Message-ID: <130882.c2136183305@nixpkgs.nixlore.dev>
In-Reply-To: <130882@nixpkgs.nixlore.dev>
References: <130882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130882#issuecomment-2136183305
X-GitHub-Login: workflow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another note in the long list of strange audio adventures on this Laptop:

After switching to `pipewire`, I now have to enable the following Alsa channel capture:

![image](https://github.com/NixOS/nixpkgs/assets/1276854/e6a58de9-7684-46a0-8c65-048a500418a9)

...after every reboot for the internal microphone to work.
