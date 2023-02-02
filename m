From: "Zaechus" <Zaechus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: msbuild fails in custom derivation with fontconfig and CSC errors
Date: Thu, 02 Feb 2023 20:13:42 +0000
Message-ID: <211666.c1414318114@nixpkgs.nixlore.dev>
In-Reply-To: <211666@nixpkgs.nixlore.dev>
References: <211666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211666#issuecomment-1414318114
X-GitHub-Login: Zaechus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah I have no idea what's going on. Testing the `default.nix` by itself with `nix-build -E 'with import <nixpkgs> { }; callPackage ./default.nix { }'` works, but it fails when included in the system config.
