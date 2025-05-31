From: "iihmsunn" <iihmsunn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Flatpak apps can't launch the default browser
Date: Sat, 31 May 2025 02:42:18 +0000
Message-ID: <189851.c2924056208@nixpkgs.nixlore.dev>
In-Reply-To: <189851@nixpkgs.nixlore.dev>
References: <189851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189851#issuecomment-2924056208
X-GitHub-Login: iihmsunn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another thing that still caused me this issue is having the $BROWSER variable set, it overrides xdg-settings in a way that is not compatible with flatpak apparently
