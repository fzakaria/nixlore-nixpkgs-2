From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make fetchFromGitHub & friends overridable
Date: Thu, 22 Dec 2022 21:36:24 +0000
Message-ID: <158968.c1363372452@nixpkgs.nixlore.dev>
In-Reply-To: <158968@nixpkgs.nixlore.dev>
References: <158968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158968#issuecomment-1363372452
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What would be a usecase for this?

Doing: `pkgs.x.overrideAttrs (old: { src = old.src.override { sha256 = "xxx"; } })` rather than rebuilding the whole fetchFromX signature.
