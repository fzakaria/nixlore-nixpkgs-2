From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] handbrake: 1.3.3 -> 1.4.2
Date: Sun, 07 Nov 2021 20:21:51 +0000
Message-ID: <143654.c962674661@nixpkgs.nixlore.dev>
In-Reply-To: <143654@nixpkgs.nixlore.dev>
References: <143654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143654#issuecomment-962674661
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like this release broke darwin < 10.13 by using some 10.13-only available symbols. I think it would be simple to fix this with a downstream patch, but this will be unfeasible in the next release that includes https://github.com/HandBrake/HandBrake/commit/91b0e9982fa467d7a66760cf5277829e1d578115. Shall I just mark it broken on darwin < 10.13?
