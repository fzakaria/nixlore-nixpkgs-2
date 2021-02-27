From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Full.withPackages (ps: [ps.virtualenv]) no longer builds
Date: Sat, 27 Feb 2021 07:56:38 +0000
Message-ID: <114475.c787032217@nixpkgs.nixlore.dev>
In-Reply-To: <114475@nixpkgs.nixlore.dev>
References: <114475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114475#issuecomment-787032217
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yikes, these type of errors are bad. Turns out it was a regression from improving cross-compilation support https://github.com/NixOS/nixpkgs/pull/114538.
