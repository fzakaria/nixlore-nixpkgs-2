From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kotatogram-desktop fails to start while loading shared libraries
Date: Fri, 22 Jul 2022 06:07:04 +0000
Message-ID: <182426.c1192217474@nixpkgs.nixlore.dev>
In-Reply-To: <182426@nixpkgs.nixlore.dev>
References: <182426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182426#issuecomment-1192217474
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's weird, maybe there were some changes to gcc, I see libpipewire-0.3.so.0 in the output of `readelf -d`, but no RPATH for it...
