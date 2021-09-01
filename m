From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: netbsd.compat cannot be cross-compiled
Date: Wed, 01 Sep 2021 02:29:12 +0000
Message-ID: <135332.c909817928@nixpkgs.nixlore.dev>
In-Reply-To: <135332@nixpkgs.nixlore.dev>
References: <135332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135332#issuecomment-909817928
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you remove all `HOST_` from `tools/compat/Makefile` I think that might actually get you decently close?
