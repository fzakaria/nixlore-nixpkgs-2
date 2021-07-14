From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clickhouse does not get built by Hydra
Date: Wed, 14 Jul 2021 16:11:03 +0000
Message-ID: <130101.c880023986@nixpkgs.nixlore.dev>
In-Reply-To: <130101@nixpkgs.nixlore.dev>
References: <130101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130101#issuecomment-880023986
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that it can use more than 2G of space during the build, but the result of the build must be below 2G at the end of the build.
