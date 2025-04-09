From: "vinylen" <vinylen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 1password op commandline no longer works since desktop app integration was introduced
Date: Wed, 09 Apr 2025 08:34:02 +0000
Message-ID: <258139.c2788793379@nixpkgs.nixlore.dev>
In-Reply-To: <258139@nixpkgs.nixlore.dev>
References: <258139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258139#issuecomment-2788793379
X-GitHub-Login: vinylen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've found a workaround for now.

`1password --ozone-platform=wayland > /dev/null 2>&1 & ` in my shell to start 1password in the background. Then i can authenticate via `op signin` again.
