From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] paperless: move `PYTHONPATH` definition to module
Date: Mon, 05 Sep 2022 12:49:14 +0000
Message-ID: <189852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189852
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#### Copy of main commit msg
`paperless-ngx.pythonPath` was incomplete due to the missing paperless-ngx source, so it had to be amended in the service.
Instead of amending it, define it entirely in the service.
                                                                                                                                    
This allows an override of `paperless-ngx.propagatedBuildInputs` to be reflected in the service's `PYTHONPATH`.

###### Things done
- [x] `nixosTests.paperless` (`x86_64-linux`)

cc @mweinelt

---
GitHub: https://github.com/NixOS/nixpkgs/pull/189852
base-commit: ce2fb59c6422c6c377095863b7a72720713f2ea8
