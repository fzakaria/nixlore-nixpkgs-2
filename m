From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.nbclient: always disable tests, fixes #171493
Date: Wed, 04 May 2022 20:13:44 +0000
Message-ID: <171572.c1117849802@nixpkgs.nixlore.dev>
In-Reply-To: <171572@nixpkgs.nixlore.dev>
References: <171572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171572#issuecomment-1117849802
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would normally prefer to just disable the failing test that requires nbconvert

You would need to disable the entire file because the import will fail.



> it sounds like you have a more permanent fix in the works already?

https://github.com/NixOS/nixpkgs/pull/171573/files#diff-f7dcb3d342bcf7ef08c6084830b7b0301bb726c51d3303d53ee5b4e6cd8766cd
