From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ryujinx: Add dependencies for the Avalonia UI
Date: Wed, 17 Aug 2022 16:46:36 +0000
Message-ID: <187070.c1218263320@nixpkgs.nixlore.dev>
In-Reply-To: <187070@nixpkgs.nixlore.dev>
References: <187070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187070#issuecomment-1218263320
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll add the `GDK_BACKEND` variable, but I don't think forcing `SDL_IM_MODULE` is a good idea since it will break other IMEs like `ibus`.
