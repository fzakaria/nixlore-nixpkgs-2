From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jre_minimal: strip libraries
Date: Tue, 09 Mar 2021 13:22:08 +0000
Message-ID: <115523.c793891299@nixpkgs.nixlore.dev>
In-Reply-To: <115523@nixpkgs.nixlore.dev>
References: <115523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115523#issuecomment-793891299
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should we maybe also strip the full variant?

I think we already do. (if you want to check for yourself, the most interesting file to look at is `libjvm.so` - that is ~200mb without stripping and ~50mb with stripping)
