From: "GenericNerdyUsername" <GenericNerdyUsername@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: No mechanism to insert arbitrary lines to `/etc/pam.d/<file>`
Date: Tue, 22 Nov 2022 11:59:56 +0000
Message-ID: <202337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202337
X-GitHub-Login: GenericNerdyUsername
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
If you want to add pam modules, you can't use the preexisting config as there is no method to insert lines anywhere other than the start or the end, which doesn't work for the majority of modules. The only solution I've found is to specify the whole text of `/etc/pam.d/<file>`, but this means that any changes to the original text don't get carried over.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/202337
