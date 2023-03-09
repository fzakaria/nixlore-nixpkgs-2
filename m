From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: meta.mainProgram missing
Date: Thu, 09 Mar 2023 15:05:56 +0000
Message-ID: <219567.c1462214641@nixpkgs.nixlore.dev>
In-Reply-To: <219567@nixpkgs.nixlore.dev>
References: <219567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219567#issuecomment-1462214641
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@IndeedNotJames i don't understand the code :grimacing:

does it check if the file `<package>/bin/<meta.mainProgram or pname or name>` exist? or only if `meta.mainProgram` is set?
it does not need to be set when it matches the package name

https://github.com/NixOS/nixpkgs/blob/1c0eebb1d64f4e07d4bea458b3824b959beb12d4/lib/meta.nix#L136

do you see any chance to automate it? we would at least need to know the actual binary name. then adding it to meta might be possible
