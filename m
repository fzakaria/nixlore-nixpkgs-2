From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.hlint: fix evaluation problems
Date: Tue, 02 Jun 2020 10:45:47 +0000
Message-ID: <89349.c637454628@nixpkgs.nixlore.dev>
In-Reply-To: <89349@nixpkgs.nixlore.dev>
References: <89349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89349#issuecomment-637454628
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I had thought that you would prefer to have stuff like this in `extra-packages` so that it makes the weekly updates/merges you do easier (for packages that have frequent releases).

Yes, for some packages that would be the case. For packages that I personally like and frequently use, however, it's more important to me to have them built with the respective latest versions of their dependencies so that I don't run into bugs or other issues that these updates fixed.
