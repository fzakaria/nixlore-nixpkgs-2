From: "pnmadelaine" <pnmadelaine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] camlboot: init unstable-2021-09-08
Date: Sun, 19 Sep 2021 19:27:37 +0000
Message-ID: <138519.c922523994@nixpkgs.nixlore.dev>
In-Reply-To: <138519@nixpkgs.nixlore.dev>
References: <138519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138519#issuecomment-922523994
X-GitHub-Login: pnmadelaine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Since you call this an experiment, how ready is this for production use? @Ekdohibs
> Also do you intend to work on this in future?

Apparently, the produced binary is bit-to-bit equivalent to the one produced from source with the distributed OCaml bootstrap, I guess that would make the project production ready?
At the time camlboot builds OCaml 4.07, I don't know if there's plan to extend the work to more recent versions of OCaml, but we could build incrementaly from 4.07, like guix did with rust?
