From: "patmuk" <patmuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ```flutter build ios``` fails
Date: Wed, 18 Sep 2024 13:50:14 +0000
Message-ID: <243448.c2358529937@nixpkgs.nixlore.dev>
In-Reply-To: <243448@nixpkgs.nixlore.dev>
References: <243448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243448#issuecomment-2358529937
X-GitHub-Login: patmuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Steffen70 did you mean “iOS doesn’t work without the workaround”?
I am compiling to iOS on an Apple silicon Mac - installing a tarball into the nix store and unpacking to a local, writeable, directory with mkShellNoCC. 
The problem is (probably still) that for iOS compilation flutter needs to write to (…)/artefacts, which is read-only in the nix store. 

Is anyone working on that?
