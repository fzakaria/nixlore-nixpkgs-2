From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-support.ocaml.dune: check for minimalOCamlVersion typo
Date: Thu, 10 Jun 2021 14:27:39 +0000
Message-ID: <126488.c858670459@nixpkgs.nixlore.dev>
In-Reply-To: <126488@nixpkgs.nixlore.dev>
References: <126488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126488#issuecomment-858670459
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMO this is the wrong fix. `buildDunePackage` should (quietly) accept both spellings.
