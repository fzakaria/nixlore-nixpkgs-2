From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: loslesscut-bin crashes at startup
Date: Fri, 10 Jun 2022 16:03:45 +0000
Message-ID: <176962.c1152514917@nixpkgs.nixlore.dev>
In-Reply-To: <176962@nixpkgs.nixlore.dev>
References: <176962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176962#issuecomment-1152514917
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that it works ootb on NixOS 21.11, but not on 22.05.
Caprine crashes in a similar way on NixOS 22.05:
`[2:0610/180156.893958:FATAL:gpu_data_manager_impl_private.cc(442)] GPU process isn't usable. Goodbye.`
Chromium works on both.
