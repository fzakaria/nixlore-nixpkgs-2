From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tor-browser: 404 error when downloading the source
Date: Tue, 30 Mar 2021 17:55:32 +0000
Message-ID: <114643.c810460185@nixpkgs.nixlore.dev>
In-Reply-To: <114643@nixpkgs.nixlore.dev>
References: <114643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114643#issuecomment-810460185
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The same problem still occured (with never versions)... Since tor versions change very often (we are lagging behind 2 versions), wouldn't it make sense to keep the binary in the cache ? (and if people are really worried that nix team modified Tor Browser... I guess nix team can do much worse things, and put backdoors everywhere anyway. And we can mitigate TorBrowser modification with some sha checking.)
