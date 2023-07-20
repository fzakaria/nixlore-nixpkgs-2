From: "osnyx" <osnyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: acme: (Initial) Generation of multiple certs can be triggered concurrently, causing high system load
Date: Thu, 20 Jul 2023 15:42:54 +0000
Message-ID: <232505.c1644160448@nixpkgs.nixlore.dev>
In-Reply-To: <232505@nixpkgs.nixlore.dev>
References: <232505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232505#issuecomment-1644160448
X-GitHub-Login: osnyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've now implemented a hopefully non-complex enough locking solution in #244511. Feedback is very welcome.
