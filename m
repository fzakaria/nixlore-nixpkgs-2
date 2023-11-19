From: "heyimnova" <heyimnova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord-screenaudio: init at 1.9.2
Date: Sun, 19 Nov 2023 05:39:10 +0000
Message-ID: <249670.c1817754453@nixpkgs.nixlore.dev>
In-Reply-To: <249670@nixpkgs.nixlore.dev>
References: <249670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249670#issuecomment-1817754453
X-GitHub-Login: heyimnova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I just tried out this package on NixOS. Streaming is broken on 1.9.1 however updating to 1.9.2 fixes streaming with this package.
Streaming a second monitor on Wayland is buggy (low framerate/not refreshing parts of the stream) however adding qtwayland to buildInputs fixes that issue :)
