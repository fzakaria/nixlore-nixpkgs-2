From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] drawio: build from source
Date: Sat, 29 Apr 2023 18:23:36 +0000
Message-ID: <228907.rc1181112149@nixpkgs.nixlore.dev>
In-Reply-To: <228907.rc1181106216@nixpkgs.nixlore.dev>
References: <228907@nixpkgs.nixlore.dev> <228907.rc1181106216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228907#discussion_r1181112149
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/drawio/default.nix b/pkgs/applications/graphics/drawio/default.nix

Could it be a mesa version mismatch between your system and the Nixpkgs you built the application from?  I see messages like that sometimes in that scenario.
