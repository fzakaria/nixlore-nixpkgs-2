From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oguri: reduce supported platforms
Date: Fri, 17 Feb 2023 14:05:58 +0000
Message-ID: <216800.c1434697359@nixpkgs.nixlore.dev>
In-Reply-To: <216800@nixpkgs.nixlore.dev>
References: <216800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216800#issuecomment-1434697359
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Usually I would `inherit (wayland.meta) platforms;`, however recently it bugged ofborg because God knows why wayland included Darwin support.

(have I said why I hate the linux-only approach of wayland?)
