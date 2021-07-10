From: "Armoken" <Armoken@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Ability to change permissions of user home directory
Date: Sat, 10 Jul 2021 20:53:58 +0000
Message-ID: <129885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/129885
X-GitHub-Login: Armoken
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am trying to setup minidlna server which run from minidlna user and can't read directories with media content from my user's home directory due to 700 permissions on it.

I think that option **users.user.homeDirectoryPermissions** wich require integer or string chmod value will be enough comfortable.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/129885
