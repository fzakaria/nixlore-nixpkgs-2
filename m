From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.Dotenv: init at 0.002
Date: Tue, 07 Jul 2020 18:07:27 +0000
Message-ID: <92605.c655032931@nixpkgs.nixlore.dev>
In-Reply-To: <92605@nixpkgs.nixlore.dev>
References: <92605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92605#issuecomment-655032931
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No! Curse you `perl 5.32`!

`Pod::Parser` was removed from perl 5.32, causing `Pod::Coverage` to fail.
