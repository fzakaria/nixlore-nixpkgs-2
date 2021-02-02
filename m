From: "Scriptkiddi" <Scriptkiddi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/chrony: add types
Date: Tue, 02 Feb 2021 07:21:12 +0000
Message-ID: <110686.c771425452@nixpkgs.nixlore.dev>
In-Reply-To: <110686@nixpkgs.nixlore.dev>
References: <110686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110686#issuecomment-771425452
X-GitHub-Login: Scriptkiddi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `initstepslew.threshold` should be a `float`, not an `int`.

Are you sure about that? The documentation is not really explicit on it, https://chrony.tuxfamily.org/doc/3.5/chrony.conf.html 
It could be that you want that error correction to be less than a second but im not sure how often that is used in practice.
I prepared a commit just in case we want to allow floats, let me know what you think and i will open a pr if nessacery
https://github.com/helsinki-systems/nixpkgs/commit/fbaa76b8a09abe7e85931324a5c86080da4a9ed2
