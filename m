From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] agda nixos test: fix hello world program
Date: Mon, 22 Mar 2021 10:24:53 +0000
Message-ID: <116677.c803951314@nixpkgs.nixlore.dev>
In-Reply-To: <116677@nixpkgs.nixlore.dev>
References: <116677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116677#issuecomment-803951314
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the nixos test should be added to `agda.passthru.tests` and `agda.standard-library.passthru.tests` so we don't accidentally break this example. If it is added there, ofborg will automatically run it when the agda or the standard library are changed.
