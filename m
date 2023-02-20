From: "nova-nowiz" <nova-nowiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS PKI certification option names are unclear
Date: Mon, 20 Feb 2023 22:56:49 +0000
Message-ID: <217382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217382
X-GitHub-Login: nova-nowiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From the source code, we can see that the `pki.certificationFiles` and `pki.certifications` are instead extra files and strings added to the `cacert` package.
https://github.com/NixOS/nixpkgs/blob/0cf4274b5d06325bd16dbf879a30981bc283e58a/nixos/modules/security/ca.nix#L9-L14
I would suggest for clarity to change the name of these options to `pki.extraCertificationFiles` and `pki.extraCertifications`.
The example given for the `pki.certificationFiles` should also be changed since it doesn't reflect the real use of the option.
https://github.com/NixOS/nixpkgs/blob/0cf4274b5d06325bd16dbf879a30981bc283e58a/nixos/modules/security/ca.nix#L22-L35
A user has to go through the code and understand the nix language to understand what these options do.

I'm pinging you @lukegb since you contributed recently to these options, but I can make a pull request for the asked changes if I get prior consent.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/217382
