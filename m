From: "pshirshov" <pshirshov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plasma on wayland: legacy X11 apps fail to autostart due to missing X11 server but start flawlessly after plasma gets initialized
Date: Tue, 11 Apr 2023 13:54:30 +0000
Message-ID: <225605.c1503400822@nixpkgs.nixlore.dev>
In-Reply-To: <225605@nixpkgs.nixlore.dev>
References: <225605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225605#issuecomment-1503400822
X-GitHub-Login: pshirshov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm. It definitely looks like setting this option to `false` fixes the issue. Is it something expected/well known?.. Why it's not a default value then?
