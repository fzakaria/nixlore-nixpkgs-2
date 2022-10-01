From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgtkflow: split into 3 separate derivations
Date: Sat, 01 Oct 2022 22:54:43 +0000
Message-ID: <193697.c1264500411@nixpkgs.nixlore.dev>
In-Reply-To: <193697@nixpkgs.nixlore.dev>
References: <193697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193697#issuecomment-1264500411
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks better now but there are still dependencies:

https://notabug.org/grindhold/libgtkflow/src/dd05b097d33abfa766d648c3d53456f150a17725/libgtkflow4/meson.build#L56
https://notabug.org/grindhold/libgtkflow/src/dd05b097d33abfa766d648c3d53456f150a17725/libgtkflow4/meson.build#L100

Also all these conditionals are no longer needed:

https://notabug.org/grindhold/libgtkflow/src/dd05b097d33abfa766d648c3d53456f150a17725/libgflow/meson.build#L38
