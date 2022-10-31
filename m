From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kernel: replace boot.isContainer with boot.kernel.enable
Date: Mon, 31 Oct 2022 11:12:44 +0000
Message-ID: <197917.r1161703435@nixpkgs.nixlore.dev>
In-Reply-To: <197917@nixpkgs.nixlore.dev>
References: <197917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197917#pullrequestreview-1161703435
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There might be more places where `!config.boot.isContainer` should be replaced with `config.boot.kernel.enable`. Can't really say without knowing what use case you have in mind.
