From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keepassxc: Enable networking by default
Date: Mon, 09 Nov 2020 21:41:58 +0000
Message-ID: <103146.c724295318@nixpkgs.nixlore.dev>
In-Reply-To: <103146@nixpkgs.nixlore.dev>
References: <103146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103146#issuecomment-724295318
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Firstly, I think you're misquoting me / taking what I said out of context. My takeaway from upstream enabling this is that people who are likely more qualified than us have deemed the potential risk imposed by this option to be negligible and I point out that other distros enable it because that means people coming from those will expect the features to be available (as I did); I did not mean to say that "everyone else is doing it, therefore it's a good idea".

Secondly, no I have not studied the code carefully, if that's what you were implying; I trust that upstream provides something secure enough for my use case - if you don't, you probably shouldn't use its software.

Lastly, I feel like you're worrying _way_ too much over a feature that could _theoretically_ be used as an attack vector when there's a much more obvious one already enabled - the browser integration. The way the favicon fetching works, it's also _entirely optional_, even when enabled at compile time; you have to press a dedicated `fetch favicon` button for it to actually do it.
