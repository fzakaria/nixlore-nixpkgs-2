From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3{8,10}Packages.eventlet broken
Date: Thu, 13 Jan 2022 12:15:22 +0000
Message-ID: <154879.c1012082805@nixpkgs.nixlore.dev>
In-Reply-To: <154879@nixpkgs.nixlore.dev>
References: <154879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154879#issuecomment-1012082805
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Strange, I can't reproduce the error with 3.8 anymore :thinking: it seems that although the tests ~failed~ threw exceptions, and this was visible during `nix-build`, the derivation did successfully build.
