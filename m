From: "alinanorakari" <alinanorakari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] correct key name in output of ssh-keygen command
Date: Wed, 29 Mar 2023 11:57:24 +0000
Message-ID: <223737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223737
X-GitHub-Login: alinanorakari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the ssh-keygen example specifies `example-key` as the name for the key in the command line, then uses `test-key` in the example output. That's not the output that would be generated from executing the command and it's probably a remnant of a previous version of this example. Later in the example for the filesystem configuration, example-key is used as expected.

###### Description of changes

I've corrected the two occurrences of `test-key` in the example to be `example-key` to bring them in line with the command and later on the same page the SSHFS configuration example.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/223737
base-commit: b6fd86564346424efe4526ec9c098fa3f4c9b9f9
