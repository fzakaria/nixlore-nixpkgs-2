From: "Uzay-G" <Uzay-G@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: archivy fails to run
Date: Sat, 17 Jul 2021 17:57:16 +0000
Message-ID: <130460.c881936004@nixpkgs.nixlore.dev>
In-Reply-To: <130460@nixpkgs.nixlore.dev>
References: <130460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130460#issuecomment-881936004
X-GitHub-Login: Uzay-G
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is because in https://github.com/NixOS/nixpkgs/blob/dadf56e3a6835f2cc8047e4ae8569b0343d53892/pkgs/applications/misc/archivy/default.nix#L44 the version requirements are loosened and an incompatible new version of flask is used to run archivy. Removing this change to the version constraints for flask would fix the problem.
