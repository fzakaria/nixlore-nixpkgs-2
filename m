From: "pjones" <pjones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lisp-packages.nix: update Nyxt
Date: Fri, 15 Oct 2021 22:19:02 +0000
Message-ID: <131665.c944773704@nixpkgs.nixlore.dev>
In-Reply-To: <131665@nixpkgs.nixlore.dev>
References: <131665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131665#issuecomment-944773704
X-GitHub-Login: pjones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a way to locally override `lispPackages` with something like an overlay?  I want to use a newer nyxt but since `lispPackages` is just an attribute set I'm not sure how to override `nyxt` *and* `cl-webkit2`.
