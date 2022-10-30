From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wolfssl: 5.5.1 -> 5.5.2
Date: Sun, 30 Oct 2022 19:57:38 +0000
Message-ID: <198558.c1296338517@nixpkgs.nixlore.dev>
In-Reply-To: <198558@nixpkgs.nixlore.dev>
References: <198558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198558#issuecomment-1296338517
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, looks like it might need to be `propagatedBuildInputs`, as its dependents now also seem to need it.
