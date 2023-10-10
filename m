From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] action-validator: init at 0.5.3
Date: Tue, 10 Oct 2023 16:13:25 +0000
Message-ID: <260217.r1668209650@nixpkgs.nixlore.dev>
In-Reply-To: <260217@nixpkgs.nixlore.dev>
References: <260217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260217#pullrequestreview-1668209650
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks like they don't hard-code version in the src, would be cool to patch it:
```console
╭─pedrohlc at desktop in /home/pedrohlc/.cache/nixpkgs-review/pr-260217
╰─λ ./results/action-validator/bin/action-validator --version
action-validator 0.0.0-git
```

But gets my approval anyway.

Reviewed-by: PedroHLC <PedroHLC@users.noreply.github.com>
