From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hidapi: drop cross conditional on gnum4
Date: Thu, 31 Dec 2020 13:37:09 +0000
Message-ID: <108044.c752960646@nixpkgs.nixlore.dev>
In-Reply-To: <108044@nixpkgs.nixlore.dev>
References: <108044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108044#issuecomment-752960646
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~Its on `PATH`, not `HOST_PATH`. That means its incorrectly propagated by something. Probably `bison` or `libtool2`. They should use `propagatedNativeBuildInputs` instead or not propagate at all.~
