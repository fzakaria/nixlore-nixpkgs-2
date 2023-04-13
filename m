From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/78] flutter: 3.3.3 -> 3.7.12, add Linux desktop support during development, improve wrapping, patching and determinism
Date: Thu, 13 Apr 2023 12:08:38 +0000
Message-ID: <201027.c1506854625@nixpkgs.nixlore.dev>
In-Reply-To: <201027@nixpkgs.nixlore.dev>
References: <201027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201027#issuecomment-1506854625
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've got `mkFlutterApp` working. It's not longer in charge of configuring the build environment or supplying general build dependencies - this was re-implemented in the wrapper earlier. It also no longer fetches artifacts or includes them in hash calculations.

Can anyone confirm the yubioath-flutter vendor hash on x64? I get `sha256-JQY4Uv0K3OFaiJy2k31TUTKk62PubjWdzGo9TukYVkE=`.
