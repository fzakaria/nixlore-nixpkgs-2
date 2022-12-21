From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Inkscape won't run, can't load libpoppler.
Date: Wed, 21 Dec 2022 18:04:40 +0000
Message-ID: <207117.c1361780369@nixpkgs.nixlore.dev>
In-Reply-To: <207117@nixpkgs.nixlore.dev>
References: <207117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207117#issuecomment-1361780369
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The patch is only relevant at build time and was removed since it is part of the update.

Do you perhaps have `LD_LIBRARY_PATH` environment variable in your environment?
