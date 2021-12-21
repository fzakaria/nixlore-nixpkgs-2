From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: building package with bazel and clang fails due to C++ headers not found
Date: Tue, 21 Dec 2021 02:22:14 +0000
Message-ID: <150655.c998415615@nixpkgs.nixlore.dev>
In-Reply-To: <150655@nixpkgs.nixlore.dev>
References: <150655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150655#issuecomment-998415615
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good call out! So it's possible other derivations have added their own darwin workarounds for this issue and we could remove them if we have a more compatible wrapper.
