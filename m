From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/usbguard: rework
Date: Thu, 23 Jul 2020 13:57:42 +0000
Message-ID: <93702.c663022668@nixpkgs.nixlore.dev>
In-Reply-To: <93702@nixpkgs.nixlore.dev>
References: <93702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93702#issuecomment-663022668
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, and `LogsDIrectory=` for the `auditFilePath` - if we can't redirect it to just be put to the systemd journal, which would even be preferrable.
