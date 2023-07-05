From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `tandoor-recipes`: add open food data plug-in
Date: Wed, 05 Jul 2023 20:10:30 +0000
Message-ID: <241758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/241758
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Feature request
`tandoor-recipes` has added support for plug-ins, more specifically for its [`open-tandoor-data`](https://github.com/TandoorRecipes/open-tandoor-data) plug-in.

The plug-in is _not_ included in the `requirements.txt`, but instead installed in an ad-hoc manner.

### Expected behavior
The `tandoor-recipes` module should (optionally?) include the plug-in.

### Additional context
See their [workflow](https://github.com/TandoorRecipes/recipes/blob/develop/.github/workflows/build-docker-open-data.yml) for how to set it up.

### Notify maintainers

@ambroisie

---
GitHub: https://github.com/NixOS/nixpkgs/issues/241758
