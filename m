From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Order of link flags for rust seems significant now
Date: Tue, 19 Jul 2022 00:04:06 +0000
Message-ID: <173711.c1188453252@nixpkgs.nixlore.dev>
In-Reply-To: <173711@nixpkgs.nixlore.dev>
References: <173711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/173711#issuecomment-1188453252
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@duxovni aha, yes, I think this is exactly it. I was surprised to find that `-l` flags were missing from the output when trying with recent nixpkgs and Rust 1.62 because their wrong order was the cause of an error to start with. I will close the ticket, thank you for the link.
