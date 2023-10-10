From: "Ch1keen" <Ch1keen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ronin: 2.0.4 -> 2.0.5
Date: Tue, 10 Oct 2023 15:08:26 +0000
Message-ID: <260214.c1755652078@nixpkgs.nixlore.dev>
In-Reply-To: <260214@nixpkgs.nixlore.dev>
References: <260214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260214#issuecomment-1755652078
X-GitHub-Login: Ch1keen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Ronin is both applications and a collection of libraries. This is why I used `bundlerEnv` instead of `bundlerApp`.

Should I consider splitting the packages into two separate entities? In this case, one would be dedicated to the application (the current one), while the other would focus on libraries (rubyPackages.ronin).
