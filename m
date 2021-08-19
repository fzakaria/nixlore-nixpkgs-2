From: "babbaj" <babbaj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam/proton: missing icd files for nvidia
Date: Thu, 19 Aug 2021 02:51:51 +0000
Message-ID: <134556.c901568213@nixpkgs.nixlore.dev>
In-Reply-To: <134556@nixpkgs.nixlore.dev>
References: <134556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/134556#issuecomment-901568213
X-GitHub-Login: babbaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looks like I slightly misidentified the cause but this isn't a new problem https://github.com/NixOS/nixpkgs/issues/108598#issuecomment-853473098
adding this to my config completely fixed it but I think a more general fix can be done with /run/opengl-driver/
https://github.com/NixOS/nixpkgs/issues/108598#issuecomment-858095726
this is essentially a duplicate of https://github.com/NixOS/nixpkgs/issues/126428
