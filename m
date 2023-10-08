From: "holymonson" <holymonson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: coreutils on darwin
Date: Sun, 08 Oct 2023 10:33:53 +0000
Message-ID: <259731.c1751990869@nixpkgs.nixlore.dev>
In-Reply-To: <259731@nixpkgs.nixlore.dev>
References: <259731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259731#issuecomment-1751990869
X-GitHub-Login: holymonson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @dasJ. 

@emilytrau Here rise 2 questions:
1. Why a package under `os-specific/linux` will be built on darwin? Should it change `platforms = platforms.unix;` to `platforms.linux`?
2. Should it be a package (coreutils) under minimal-bootstrap have a more advanced version (9.4) then the normal one (9.3)?
