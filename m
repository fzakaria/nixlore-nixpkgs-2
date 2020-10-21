From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtapi: fix build for linux
Date: Wed, 21 Oct 2020 04:37:39 +0000
Message-ID: <101226.c713297357@nixpkgs.nixlore.dev>
In-Reply-To: <101226@nixpkgs.nixlore.dev>
References: <101226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101226#issuecomment-713297357
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package should be able to build on linux as well as darwin. Since the failure is in `postInstall`, it probably did build. Can we make the `postInstall` step conditional instead?
