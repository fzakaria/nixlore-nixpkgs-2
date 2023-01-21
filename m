From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uptime-kuma: 1.19.2 -> 1.19.6
Date: Sat, 21 Jan 2023 21:57:58 +0000
Message-ID: <211994.c1399340374@nixpkgs.nixlore.dev>
In-Reply-To: <211994@nixpkgs.nixlore.dev>
References: <211994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211994#issuecomment-1399340374
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Depends on #212001 because uptime-kuma changed the way the ping monitor is working: the ping executable now has to be available in path.
