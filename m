From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Fix eval with `nix-env -qas`
Date: Wed, 17 Nov 2021 15:30:28 +0000
Message-ID: <146403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146403
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
At least on NixOS, it fails to evaluate as follows:

	$ nix-env -qaPs -f .
	error: attribute '__propagatedImpureHostDeps' missing

cc @NixOS/darwin-maintainers

---
GitHub: https://github.com/NixOS/nixpkgs/pull/146403
base-commit: 622582f91eb3767d68af0904d625be9fd5c12804
