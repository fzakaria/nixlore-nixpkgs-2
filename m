From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: add buildPlatformCanExecuteHostPlatform
Date: Fri, 10 Mar 2023 07:21:58 +0000
Message-ID: <220435.c1463380791@nixpkgs.nixlore.dev>
In-Reply-To: <220435@nixpkgs.nixlore.dev>
References: <220435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220435#issuecomment-1463380791
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I like the idea, i am not an expert by any means on the topic, but isn't the architecture inferior list not something that should be used here? https://github.com/NixOS/nixpkgs/blob/564e20e62dc9fcf1af8a8eb7ddbcb62592e5a4f4/lib/systems/architectures.nix#L41 i did not find what canExecute does in detail, either i did overscroll it or am just blind if it's using this.
sadly it's also not filled for your use case.
