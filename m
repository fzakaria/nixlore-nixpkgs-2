From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] losslesscut-bin: init at 3.33.1
Date: Fri, 09 Apr 2021 10:03:52 +0000
Message-ID: <108512.c816573657@nixpkgs.nixlore.dev>
In-Reply-To: <108512@nixpkgs.nixlore.dev>
References: <108512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108512#issuecomment-816573657
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Seems like calling the per-platform files in a let-expression makes them impossible to override (AFAIK).

@ryneeverett Would it be better for the three of them be visible in all-packages.nix or should I put them in the `passthru`?
