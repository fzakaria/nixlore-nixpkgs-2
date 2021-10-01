From: "Uthar" <Uthar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] nixos: add networking.includeFQDNAndHostnameEntries
Date: Fri, 01 Oct 2021 14:04:37 +0000
Message-ID: <140153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140153
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(See 234d95a6fc75208266049fa2f57641d6f4e5bd2)

When set to false, this option prevents DNS entries from being overridden (when FQDN should resolve to the public IP address instead of 127.0.0.1) 

I had this problem when deploying multiple machines with nixops (e.g. a Zookeeper cluster doesn't work without this, because each peer binds on 127.0.0.2)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/140153
base-commit: 1066137385d133df8ecd666b77a942e9dbc62563
