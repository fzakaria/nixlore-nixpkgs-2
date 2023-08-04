From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3.pkgs.ninja-python: replace with a stub implementation
Date: Fri, 04 Aug 2023 03:09:50 +0000
Message-ID: <246963.c1664909893@nixpkgs.nixlore.dev>
In-Reply-To: <246963@nixpkgs.nixlore.dev>
References: <246963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246963#issuecomment-1664909893
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also went ahead and optimistically renamed `ninja-python` to `ninja` so it can be a transparent shim to Python packages. My sense is that is how most Python packages receive ninja and, if this works, it will require less work to get dependency validation passing in the new Python bootstrapping process.
