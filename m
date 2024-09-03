From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Disable test timeouts in meson check globally
Date: Tue, 03 Sep 2024 16:20:09 +0000
Message-ID: <247024.c2326937576@nixpkgs.nixlore.dev>
In-Reply-To: <247024@nixpkgs.nixlore.dev>
References: <247024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247024#issuecomment-2326937576
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm running into the same issue. Is there currently a workaround?

@szh `mesonCheckFlags = [ "--timeout-multiplier" "0" ];`
