From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: smartgithg
Date: Sat, 08 Apr 2023 22:44:53 +0000
Message-ID: <225278.c1500991565@nixpkgs.nixlore.dev>
In-Reply-To: <225278@nixpkgs.nixlore.dev>
References: <225278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225278#issuecomment-1500991565
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this also happens on nixos-unstable even though the package has been updated many times since 22.11

it seems upstream has either replaced the files intentionally or they have been compromised. please contact upstream asking why they have replaced release files.
if someone updates the hash then they should diff the differences to make sure the new file isn't compromised

also cc @Korny666 @Ten0 who recently updated the package
