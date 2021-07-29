From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Elixir LS is being built with incorrect OTP version when overriding elixir input
Date: Thu, 29 Jul 2021 10:35:45 +0000
Message-ID: <131815.c889005643@nixpkgs.nixlore.dev>
In-Reply-To: <131815@nixpkgs.nixlore.dev>
References: <131815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/131815#issuecomment-889005643
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Defining a default is the right approach I think.
You would also need to do make hex have the same overrideable elixir, and make all the fetch-mix-deps and mix-release functions also accept a custom hex derivation.
All in all, completely possible, just a bit of work. If you are interested in making this change, I'm happy to review and help you merge it.
