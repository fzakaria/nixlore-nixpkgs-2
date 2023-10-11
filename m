From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] minimal-bootstrap: component packages for `bootstrap-tools`
Date: Wed, 11 Oct 2023 01:30:59 +0000
Message-ID: <260193.c1756597491@nixpkgs.nixlore.dev>
In-Reply-To: <260193@nixpkgs.nixlore.dev>
References: <260193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260193#issuecomment-1756597491
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> cool cool. any thoughts on dropping some of the non-static copies that aren't used?

This is good feedback and something that could use better clarity. The `-static` suffix isn't properly descriptive of the purpose, which is to rebuild a non-hacky version with gcc that is suitable to be used "externally" to minimal-bootstrap. I'm not sure what to call this.
