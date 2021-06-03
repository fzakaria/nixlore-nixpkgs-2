From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rebar3Relx: link executables to bin dir and remove unnecessary dependency
Date: Thu, 03 Jun 2021 11:33:19 +0000
Message-ID: <124779.c853800893@nixpkgs.nixlore.dev>
In-Reply-To: <124779@nixpkgs.nixlore.dev>
References: <124779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124779#issuecomment-853800893
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After doing a little more digging, I suspect that the setup-hook of erlang is to blame here.
This could what is adding erlang as a dependency even if you remove all references to it in the resulting closure.
