From: "tnias" <tnias@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/usbguard: rework
Date: Wed, 29 Jul 2020 11:57:16 +0000
Message-ID: <93702.c665621030@nixpkgs.nixlore.dev>
In-Reply-To: <93702@nixpkgs.nixlore.dev>
References: <93702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93702#issuecomment-665621030
X-GitHub-Login: tnias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I set `AuditFilePath=/var/log/usbguard/usbguard-audit.log` an audit log gets written to the specified file _and_ the journal. If I do not specify a file path, there are no more audit logs in the journal.
With `AuditFIlePath=/dev/null` the journal audit logs are still there and we can drop the file in /var/log.

Also some of the options were dropped and text reworked.
