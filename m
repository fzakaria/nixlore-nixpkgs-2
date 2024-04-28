From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: protonvpn-gui: dns stops working after removing package
Date: Sun, 28 Apr 2024 13:24:43 +0000
Message-ID: <256764.c2081484388@nixpkgs.nixlore.dev>
In-Reply-To: <256764@nixpkgs.nixlore.dev>
References: <256764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256764#issuecomment-2081484388
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did you disconnect first? That interface should be gone when protonvpn is disconnected. Closing the GUI is not enough; it will remain in the background.
