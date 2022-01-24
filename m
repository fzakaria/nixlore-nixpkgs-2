From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-test-driver: use python-tesseract rather than calling tesseract from shell
Date: Mon, 24 Jan 2022 16:38:16 +0000
Message-ID: <156555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156555
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We currently call the `tesseract` program directly and parse the results, but there is a nice python wrapper around this. This gives us a lot more features (like identifying _where_ text is rather than just _which_ text it is) for a lot less work.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/156555
