From: "progval" <progval@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mrustc: init at 0.9
Date: Mon, 05 Apr 2021 09:49:54 +0000
Message-ID: <113817.c813310730@nixpkgs.nixlore.dev>
In-Reply-To: <113817@nixpkgs.nixlore.dev>
References: <113817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113817#issuecomment-813310730
X-GitHub-Login: progval
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I started updating the nix expression to work with the current mrustc master, which supports rust 1.39: https://github.com/ProgVal/nixpkgs/commit/07b59ad2e72d537624d7f53539942236313f6c38

But I still can't use it to build even build rust 1.29 (``error: cannot satisfy dependencies so `std` only shows up once``) and can't find how to fix it. Feel free to pick up where I stopped
