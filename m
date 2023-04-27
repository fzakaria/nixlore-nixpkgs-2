From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clickhouse: 22.8.5.29 -> 23.3.1.2823
Date: Thu, 27 Apr 2023 14:21:21 +0000
Message-ID: <227520.c1525786783@nixpkgs.nixlore.dev>
In-Reply-To: <227520@nixpkgs.nixlore.dev>
References: <227520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227520#issuecomment-1525786783
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

trying to build your branch, I've got a hash failure 
"sha256-LlJWH3L1HJWiwNxw0rum2PpwaAx1EYTudOk6+niff2Q="
and also a requirement to upgrade llvm to 15.
Did you try to build clickhouse on your local machine or did you run the "nix-update" script ?
Maybe you have different settings, but it looks like this simple update will not work as is.
