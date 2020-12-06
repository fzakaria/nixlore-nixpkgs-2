From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/workflows: build NixOS/Nixpkgs manuals
Date: Sun, 06 Dec 2020 06:58:53 +0000
Message-ID: <106036.c739464756@nixpkgs.nixlore.dev>
In-Reply-To: <106036@nixpkgs.nixlore.dev>
References: <106036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106036#issuecomment-739464756
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested:

    ${builtins.readFile ../../../.ssh/id_rsa}

with restricted-eval and it returns: `access to path '/home/joerg/.ssh/id_rsa' is forbidden in restricted mode`
