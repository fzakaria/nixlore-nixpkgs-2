From: "RatCornu" <RatCornu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/tachidesk-server: init at 0.7.0
Date: Sat, 30 Dec 2023 23:33:24 +0000
Message-ID: <257733.c1872626097@nixpkgs.nixlore.dev>
In-Reply-To: <257733@nixpkgs.nixlore.dev>
References: <257733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257733#issuecomment-1872626097
X-GitHub-Login: RatCornu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! I also found a fix by adding `-Djava.awt.headless=true` to the JVM args. What do you think better suited ?
