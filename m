From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildDotnetModule: fix sandboxed builds on darwin
Date: Thu, 23 Feb 2023 14:46:56 +0000
Message-ID: <217587.c1441916773@nixpkgs.nixlore.dev>
In-Reply-To: <217587@nixpkgs.nixlore.dev>
References: <217587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217587#issuecomment-1441916773
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I started doing a source-build of the dotnet sdk: https://github.com/NixOS/nixpkgs/pull/190129

I haven't had a chance to work on it in a while, but I did have it patching dependencies like ICU to the nix store.
