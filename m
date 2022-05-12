From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ocamlPackages.telegraml: init unstable-2021-06-17
Date: Thu, 12 May 2022 15:53:59 +0000
Message-ID: <172716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172716
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ocamlPackages.telegraml: init unstable-2021-06-17

* I was in doubt if I should propagate libraries or not. In my demo/example here, I had to add all the same buildInputs. I had checked META file and it shows as `required` there. Does `required` means it should be included in the `propagatedBuildInputs`?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/172716
base-commit: 6a5e7d3243d7007592a98168eb1a1bc9dd523fe5
