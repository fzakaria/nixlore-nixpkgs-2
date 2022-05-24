From: "Mars" <mars@possums.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/25] Update maintainer-list.nix
Date: Tue, 24 May 2022 00:38:42 +0000
Message-ID: <174215.patch.b7facc7d3b42@nixpkgs.nixlore.dev>
In-Reply-To: <174215@nixpkgs.nixlore.dev>
References: <174215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174215/commits/b7facc7d3b421a9e1d8abf55201ed4fce6632669
X-GitHub-Login: xorwyrm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 0c0fe21c41fd..8519faab2f8b 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -4,6 +4,7 @@
       # Required
       name = "Your name";
       email = "address@example.org";
+
       # Optional
       matrix = "@user:example.org";
       github = "GithubUsername";
@@ -13,8 +14,10 @@
         fingerprint = "AAAA BBBB CCCC DDDD EEEE  FFFF 0000 1111 2222 3333";
       }];
     };
+
     ```
     where
+
     - `handle` is the handle you are going to use in nixpkgs expressions,
     - `name` is your, preferably real, name,
     - `email` is your maintainer email address,
@@ -22,20 +25,27 @@
     - `github` is your GitHub handle (as it appears in the URL of your profile page, `https://github.com/<userhandle>`),
     - `githubId` is your GitHub user ID, which can be found at `https://api.github.com/users/<userhandle>`,
     - `keys` is a list of your PGP/GPG key IDs and fingerprints.
+
     `handle == github` is strongly preferred whenever `github` is an acceptable attribute name and is short and convenient.
+
     If `github` begins with a numeral, `handle` should be prefixed with an underscore.
     ```nix
     _1example = {
       github = "1example";
     };
     ```
+
     Add PGP/GPG keys only if you actually use them to sign commits and/or mail.
+
     To get the required PGP/GPG values for a key run
     ```shell
     gpg --keyid-format 0xlong --fingerprint <email> | head -n 2
     ```
+
     !!! Note that PGP/GPG values stored here are for informational purposes only, don't use this file as a source of truth.
+
     More fields may be added in the future, however, in order to comply with GDPR this file should stay as minimal as possible.
+
     Please keep the list alphabetically sorted.
     See `./scripts/check-maintainer-github-handles.sh` for an example on how to work with this data.
 */
