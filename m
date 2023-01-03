From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gamescope: not sure how to set capabilities since it uses bubblewrap
Date: Tue, 03 Jan 2023 21:45:07 +0000
Message-ID: <208936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208936
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

`gamescope` encourages people to set capabilities on the binary to enable it to change its nice level.

However, this doesn't work with the nix store. I've tried a security wrapper, but it doesn't seem to work right with bubblewrap.

Ideally for gaming users, we could solve this in a module or something so that gamescope can work as good as possible.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/208936
