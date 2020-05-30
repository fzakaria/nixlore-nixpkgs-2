From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway: deterministic .desktop file
Date: Sat, 30 May 2020 16:10:59 +0000
Message-ID: <89179.c636351919@nixpkgs.nixlore.dev>
In-Reply-To: <89179@nixpkgs.nixlore.dev>
References: <89179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89179#issuecomment-636351919
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alexarice the relevant part for `home-manager` is https://github.com/NixOS/nixpkgs/pull/89019#issuecomment-634845631 to resolve issue https://github.com/rycee/home-manager/issues/1288 (amongst others). My suggestion would be to document the following in the `enable` option of the `home-manager` module for Sway:
- `programs.sway.enable = true;` should be added to the NixOS configuration (https://github.com/NixOS/nixpkgs/pull/89019#issuecomment-634845631 and https://github.com/rycee/home-manager/issues/1288)
- Everything else should be configured via the `home-manager` module (this issue)
