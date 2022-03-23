From: "rehno-lindeque" <rehno-lindeque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pytorch-bin: 1.10.0 -> 1.11.0
Date: Wed, 23 Mar 2022 13:31:43 +0000
Message-ID: <164712.c1076379461@nixpkgs.nixlore.dev>
In-Reply-To: <164712@nixpkgs.nixlore.dev>
References: <164712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164712#issuecomment-1076379461
X-GitHub-Login: rehno-lindeque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There is no source build for torchaudio.

I had a draft PR for torchaudio source that I never quite got to finishing up properly. https://github.com/NixOS/nixpkgs/pull/160210 with some test dependencies https://github.com/NixOS/nixpkgs/pull/160206 and https://github.com/NixOS/nixpkgs/pull/160197

It had a lot of failing tests that took crazy times to run, so it was a bit difficult to verify. (I don't use torchaudio myself either, and really don't want to be a maintainer).

Anyway, if anyone is so inclined, feel free to reappropriate it
