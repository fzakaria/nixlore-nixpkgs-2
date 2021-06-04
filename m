From: "mradke" <mradke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: erlang_odbc not building correctly on OSX/darwin
Date: Fri, 04 Jun 2021 10:02:26 +0000
Message-ID: <94644.c854548848@nixpkgs.nixlore.dev>
In-Reply-To: <94644@nixpkgs.nixlore.dev>
References: <94644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94644#issuecomment-854548848
X-GitHub-Login: mradke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know why my proposed change did result in correctly building the dependency but not actually making it available.

Since I settled for a Rust solution as the driver in the meantime (due to issues with a size limit in the erlang odbc driver) I won't pursue this issues any longer.
