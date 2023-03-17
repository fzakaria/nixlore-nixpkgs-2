From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rnote: 0.5.16 -> 0.5.17
Date: Fri, 17 Mar 2023 06:33:59 +0000
Message-ID: <221519.c1473240045@nixpkgs.nixlore.dev>
In-Reply-To: <221519@nixpkgs.nixlore.dev>
References: <221519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221519#issuecomment-1473240045
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I also noticed that, unlike on Linux, `$out/share/gsettings-schemas/rnote-0.5.17/glib-2.0/schemas/gschemas.compiled` doesn't exist for the Darwin build.

I fixed that by applying https://github.com/flxzt/rnote/pull/569. Can you try again?
