From: "rgrunbla" <rgrunbla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ns-3: 3.35 -> 3.37
Date: Sun, 05 Mar 2023 07:43:05 +0000
Message-ID: <206087.c1455015415@nixpkgs.nixlore.dev>
In-Reply-To: <206087@nixpkgs.nixlore.dev>
References: <206087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206087#issuecomment-1455015415
X-GitHub-Login: rgrunbla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ns-3 is a library to do network simulation, not a binary. Arguably, the most important thing is stuff in /lib/, not even stuff in /bin/ (but it's still important to check whether the simulator works as expected).
