From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] celeste: init at 0.4.6
Date: Fri, 10 Feb 2023 23:52:37 +0000
Message-ID: <215626.c1426504253@nixpkgs.nixlore.dev>
In-Reply-To: <215626@nixpkgs.nixlore.dev>
References: <215626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215626#issuecomment-1426504253
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> On x86_64-linux I get

Ofborg has the same error on x86_64-darwin, I'm guessing the order of the packages being built is unstable, we might need to somehow force `celeste-tray` to be built first, I'm not sure if that's possible without invoking cargo twice
