From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tdesktop: 3.4.8 -> 3.5.2
Date: Sat, 05 Feb 2022 03:18:39 +0000
Message-ID: <158191.r873778066@nixpkgs.nixlore.dev>
In-Reply-To: <158191@nixpkgs.nixlore.dev>
References: <158191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158191#pullrequestreview-873778066
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Upgrading abseil-cpp is known to break other packages, as it doesn’t have a stable ABI: #100827, #107846, #110323, #113796, #118022, #146581, #154160. If you need a newer version, we’ll need to provide multiple versions in parallel.
