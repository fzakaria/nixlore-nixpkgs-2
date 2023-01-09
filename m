From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lima-bin: init binary derivation at 0.14.2
Date: Mon, 09 Jan 2023 15:16:04 +0000
Message-ID: <209171.c1375776770@nixpkgs.nixlore.dev>
In-Reply-To: <209171@nixpkgs.nixlore.dev>
References: <209171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209171#issuecomment-1375776770
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roblabla I cannot reproduce this. Works on my machine:
```console
result/bin/limactl start colima
INFO[0000] Using the existing instance "colima"
INFO[0000] [hostagent] Starting QEMU (hint: to watch the boot progress, see "/Users/tricktron/.lima/colima/serial.log")
INFO[0000] SSH Local Port: 61892
INFO[0000] [hostagent] Waiting for the essential requirement 1 of 5: "ssh"
INFO[0010] [hostagent] Waiting for the essential requirement 1 of 5: "ssh"
INFO[0020] [hostagent] Waiting for the essential requirement 1 of 5: "ssh"
INFO[0020] [hostagent] The essential requirement 1 of 5 is satisfied
INFO[0020] [hostagent] Waiting for the essential requirement 2 of 5: "user session is ready for ssh"
INFO[0020] [hostagent] The essential requirement 2 of 5 is satisfied
INFO[0020] [hostagent] Waiting for the essential requirement 3 of 5: "sshfs binary to be installed"
INFO[0020] [hostagent] The essential requirement 3 of 5 is satisfied
INFO[0020] [hostagent] Waiting for the essential requirement 4 of 5: "/etc/fuse.conf (/etc/fuse3.conf) to contain \"user_allow_other\""
INFO[0020] [hostagent] The essential requirement 4 of 5 is satisfied
INFO[0020] [hostagent] Waiting for the essential requirement 5 of 5: "the guest agent to be running"
INFO[0020] [hostagent] The essential requirement 5 of 5 is satisfied
INFO[0020] [hostagent] Mounting "/Users/tricktron" on "/Users/tricktron"
INFO[0020] [hostagent] Mounting "/tmp/colima" on "/tmp/colima"
INFO[0020] [hostagent] Waiting for the final requirement 1 of 1: "boot scripts must have finished"
INFO[0020] [hostagent] Forwarding "/var/run/docker.sock" (guest) to "/Users/tricktron/.colima/default/docker.sock" (host)
INFO[0020] [hostagent] Forwarding "/var/run/docker.sock" (guest) to "/Users/tricktron/.colima/docker.sock" (host)
INFO[0020] [hostagent] Forwarding "/run/lima-guestagent.sock" (guest) to "/Users/tricktron/.lima/colima/ga.sock" (host)
INFO[0021] [hostagent] The final requirement 1 of 1 is satisfied
INFO[0021] READY. Run `limactl shell colima` to open the shell.
```
