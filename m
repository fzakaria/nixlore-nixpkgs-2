From: "RonnyPfannschmidt" <RonnyPfannschmidt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nextcloud rich documents proxy lacks the arm64 support url
Date: Thu, 08 Sep 2022 09:35:22 +0000
Message-ID: <190295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/190295
X-GitHub-Login: RonnyPfannschmidt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/83322b7354a1004632d70b2f7436befdc3ab4aa9/nixos/modules/services/web-apps/nextcloud.nix#L1026

when deploying owncloud on a rpi3, then the arm version of the code server is used, it has slightly different urls 

richdocumentscode_arm64\/proxy has to be included in the url

---
GitHub: https://github.com/NixOS/nixpkgs/issues/190295
