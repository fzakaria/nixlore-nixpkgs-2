From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Use attribute sets for configuration data where we have formatters available
Date: Mon, 28 Dec 2020 22:07:09 +0000
Message-ID: <107849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107849
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sddm was one place where we simply used a hunk of text to create the configuration file. This makes it hard to override individual settings. Instead turn everything into an attribute set that we can use to generate the .ini/.yaml/.json/.toml config file for all services.

Reference: #107724

---
GitHub: https://github.com/NixOS/nixpkgs/issues/107849
