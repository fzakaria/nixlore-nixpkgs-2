From: "nico202" <nico202@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Limesurvey: Passwordfile not read
Date: Tue, 05 Oct 2021 12:56:51 +0000
Message-ID: <140614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140614
X-GitHub-Login: nico202
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/0699530f08290f34c532beedd66046825d9756fa/nixos/modules/services/web-apps/limesurvey.nix#L73

It seems that the config is converted to json 

https://github.com/NixOS/nixpkgs/blob/0699530f08290f34c532beedd66046825d9756fa/nixos/modules/services/web-apps/limesurvey.nix#L23

meaning that the password used will be: 'json_decode(file);'

---
GitHub: https://github.com/NixOS/nixpkgs/issues/140614
