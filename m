From: "j-hui" <j-hui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vieb: use p7zip instead precompiled 7z binary
Date: Sun, 08 Aug 2021 14:44:31 +0000
Message-ID: <133151.c894808200@nixpkgs.nixlore.dev>
In-Reply-To: <133151@nixpkgs.nixlore.dev>
References: <133151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133151#issuecomment-894808200
X-GitHub-Login: j-hui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@symphorien that could also work, but I'm not really sure how to do that. Do you have any pointers for how to do that?

I'm hesitant to just copy in nixpkgs's 7zip executable into the `node_modules/7zip-bin` directory since the `7z` binary is pulled in as part of the `7zip-bin` yarn package, and I'm worried that copying in the executable is fragile.
