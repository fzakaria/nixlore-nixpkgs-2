From: "orangecms" <orangecms@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buildNpmPackage / fetch-npm-deps runs into rate limiting
Date: Sat, 23 Sep 2023 11:13:27 +0000
Message-ID: <256873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256873
X-GitHub-Login: orangecms
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AIUI, requests are being sent out over and over again, and I do not understand why.
For a single build, that already runs into rate limits when buildings apps.

Native npm would use its cacache to avoid unnecessary requests.
Is there a chance to only request files that are not yet downloaded?

For implementation, I can help witht the Rust part, but Nix is too complicated for me at this point.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/256873
