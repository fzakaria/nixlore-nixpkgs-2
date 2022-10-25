From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Dissallow underscore in python pkg attribute
Date: Tue, 25 Oct 2022 09:52:03 +0000
Message-ID: <197228.c1290286957@nixpkgs.nixlore.dev>
In-Reply-To: <197228@nixpkgs.nixlore.dev>
References: <197228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197228#issuecomment-1290286957
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have e.g. `pyqt5-with-qtmultimedia`, `tensorflow-bin`, `tensorflow-build`, `tensorflowWithCuda`. Each of these are variants. With versions we explicitly use underscores, even for minor versions: `foo_1_3`.

I don't know what would be best with these variants. For the base attribute name we use kebabcase (lowercase and hyphens). Maybe something like `tensorflow_with_cuda`?. Note the Nixpkgs manual provides no guideline on variants.
https://nixos.org/manual/nixpkgs/stable/#sec-package-naming

cc @SuperSandro2000 @mweinelt
