From: "rytec-nl" <rytec-nl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomachine-client: Added nomachine server and rename to nomachine
Date: Tue, 28 Mar 2023 07:39:58 +0000
Message-ID: <153072.c1486365928@nixpkgs.nixlore.dev>
In-Reply-To: <153072@nixpkgs.nixlore.dev>
References: <153072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153072#issuecomment-1486365928
X-GitHub-Login: rytec-nl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes there are still multiple issues, this is what I can remember:

- Wayland does not seem to work, even though nomachine [supports it](https://kb.nomachine.com/AR02P00969?s=wayland)
- I think Pipewire, even with pulse enabled, does not work
- Client cannot read server status, due to a setuid requirement that nixos does not allow

I have not looked into the issue @gou4shi1 is having, so that is also still open.

Perhaps an initial version with comments or added assert to prevent the use with the broken parts can be merged?
