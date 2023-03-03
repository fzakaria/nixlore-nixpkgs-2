From: "sir4ur0n" <sir4ur0n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `nixosTest`: How to get `stdout`/`stderr` as they come during a `execute` or `succeed`?
Date: Fri, 03 Mar 2023 13:11:19 +0000
Message-ID: <219352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219352
X-GitHub-Login: sir4ur0n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have started using `nixosTest` (which is great!) for integration tests in a project, and so far I have not found a way to print the `stdout/stderr` as they come while using `execute` or `succeed`. Printing `stdout` once the command is done is not good enough.

My use case:
* the integration tests can take time to run (tens of minutes).
* there is no way to know if a test is stuck because nothing is printing until it's done
* even then, there is no way to see what time was spent where, as everything is printed at the end

Is this possible?
* If not, is it possible to support this use case?
* If yes, can we please document it in https://nixos.org/manual/nixos/stable/index.html#sec-nixos-tests?

cc @roberth who seemed active on `nixosTest` issues in the past :sweat_smile:

---
GitHub: https://github.com/NixOS/nixpkgs/issues/219352
