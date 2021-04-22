From: "nivadis" <nivadis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nextcloud: dont set headers in static web-app nix file or make them replaceable
Date: Thu, 22 Apr 2021 15:34:03 +0000
Message-ID: <120223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/120223
X-GitHub-Login: nivadis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
headers are set in nextcloud.nix#L704-L711

https://github.com/NixOS/nixpkgs/blob/9abe4174c776625539ffa4c21477e7cf090bb587/nixos/modules/services/web-apps/nextcloud.nix#L704-L711

with appendHttpConfig or extraConfig you only can add the same header again with another value but you can not replace the headers set in nextcloud.nix

**Expected behavior**
have an option to enable default headers and disable them to set them yourself

**Additional context**
specially for cache or content-security-policy headers annoying 

**Notify maintainers**
@Ma27

---
GitHub: https://github.com/NixOS/nixpkgs/issues/120223
