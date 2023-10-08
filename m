From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] uiua: 0.0.16 -> 0.0.17
Date: Sun, 08 Oct 2023 08:03:31 +0000
Message-ID: <259677.c1751955133@nixpkgs.nixlore.dev>
In-Reply-To: <259677@nixpkgs.nixlore.dev>
References: <259677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259677#issuecomment-1751955133
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Add a `passthru.tests.run` ? :)

I tried, but I'm unsure if I'm getting the `nativeBuildInputs` correctly, e.g. `hello` uses `finalAttrs.finalPackage`.
