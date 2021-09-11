From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot see the documentation in Evince
Date: Sat, 11 Sep 2021 19:04:20 +0000
Message-ID: <137269.c917458043@nixpkgs.nixlore.dev>
In-Reply-To: <137269@nixpkgs.nixlore.dev>
References: <137269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137269#issuecomment-917458043
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, that is annoying, usually the apps warn when something not on `PATH` but I can confirm Evince indeed does not when run using `env PATH= $(which evince)`.
