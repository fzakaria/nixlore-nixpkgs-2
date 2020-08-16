From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binwalk-full: enable visual entropy graphing (needs matplotlib)
Date: Sun, 16 Aug 2020 11:23:49 +0000
Message-ID: <95580.c674514516@nixpkgs.nixlore.dev>
In-Reply-To: <95580@nixpkgs.nixlore.dev>
References: <95580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95580#issuecomment-674514516
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does it need matplotlib during *build*-time (e.g. because some kind of extension module needs to be compiled? Or can the same functionality be obtained by simply adding `matplotlib` to the runtime closure afters in `python.withPackages`?
