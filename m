From: "buckley310" <buckley310@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Font rendering issue on Brave/Chromium on nixos unstable
Date: Fri, 24 Feb 2023 21:29:42 +0000
Message-ID: <207984.c1444534354@nixpkgs.nixlore.dev>
In-Reply-To: <207984@nixpkgs.nixlore.dev>
References: <207984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207984#issuecomment-1444534354
X-GitHub-Login: buckley310
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My thought is that if firefox is using native wayland, but brave and intellij are using xwayland, and the issue occurs because xwayland gets something wrong about DPI, either because of mismatching multi-monitor DPI, or something else. Can't try to recreate it until I know what to recreate though :P so I need those answers.
