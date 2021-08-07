From: "ob7" <ob7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: phpPackages.composer does not pick up php.withExtensions
Date: Sat, 07 Aug 2021 04:52:48 +0000
Message-ID: <132972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132972
X-GitHub-Login: ob7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The php composer package will not take into account a custom php version created using php.withExtensions etc.
The default.nix for composer takes php as an input, which will default to default php and not take into account any custom php extensions.

In order to get composer to use a php version that included extra extensions, I had to modify the default.nix file to specifically use php.withExtensions and include my extensions.

Possibly there's a different way to go about it that someone could share.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/132972
