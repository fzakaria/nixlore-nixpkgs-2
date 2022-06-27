From: "steveej" <steveej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: logseq added support for the logseq protocol (`logseq://`), we don't have a handler for it
Date: Mon, 27 Jun 2022 17:49:21 +0000
Message-ID: <179359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179359
X-GitHub-Login: steveej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Around this version logseq added support for the [logseq protocol](https://docs.logseq.com/#/page/Logseq%20Protocol) (`logseq://`), shouldn't we have a handler for it?
Something like:
`xdg.mime.defaultApplications."x-scheme-handler/logseq" = "logseq.desktop"`

_Originally posted by @necauqua in https://github.com/NixOS/nixpkgs/issues/179013#issuecomment-1167341924_

---
GitHub: https://github.com/NixOS/nixpkgs/issues/179359
