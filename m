From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nuget2nix: init at unstable-2022-02-08
Date: Thu, 10 Feb 2022 00:34:22 +0000
Message-ID: <158739.c1034356831@nixpkgs.nixlore.dev>
In-Reply-To: <158739@nixpkgs.nixlore.dev>
References: <158739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158739#issuecomment-1034356831
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This also avoids drawin in rust always into nuget and c# projects.

This is only when building the passthru.fetch-deps script, which isn't built when building the package as far as I know? (I may be wrong though, please correct me if so.)
