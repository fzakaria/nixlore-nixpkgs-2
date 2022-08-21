From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] piper: 0.5.1 -> 0.7
Date: Sun, 21 Aug 2022 18:00:30 +0000
Message-ID: <187758.c1221593456@nixpkgs.nixlore.dev>
In-Reply-To: <187758@nixpkgs.nixlore.dev>
References: <187758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187758#issuecomment-1221593456
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`mesonFlags` conventionally belongs to a different place (see https://github.com/jtojnar/nixpkgs-hammering/blob/4d8fcb9bddec74b9250ebb55a75874132dfa2538/explanations/attribute-ordering.md) and it would be better to have one meson flag per line to better facilitate browsing git history but looks good otherwise.
