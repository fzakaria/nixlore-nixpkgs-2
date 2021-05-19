From: "Zhen-hao" <Zhen-hao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: add muc_max_occupants and muc_access_whitelist to prosody or jitsi
Date: Wed, 19 May 2021 09:15:04 +0000
Message-ID: <123653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123653
X-GitHub-Login: Zhen-hao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I don't know which category this issue belongs to. Feel free to close it.

Just want to report a missing feature in [prosody](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/networking/prosody.nix) related to jitsi. 

I wanted to port [this solution](https://community.jitsi.org/t/solved-where-to-add-the-muc-max-occupants-to-limit-participants-in-a-meeting/73968/2) but couldn't find where to set `muc_max_occupants` and `muc_access_whitelist`.

Maybe it is possible to pass them in extraConfig. But I can't see how with my limited Nix knowledge.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/123653
