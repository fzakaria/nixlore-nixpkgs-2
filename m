From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mosquitto: fix escaping, types, allow multiple listeners
Date: Sat, 22 May 2021 17:36:14 +0000
Message-ID: <121888.c846440544@nixpkgs.nixlore.dev>
In-Reply-To: <121888@nixpkgs.nixlore.dev>
References: <121888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121888#issuecomment-846440544
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

okay, this is the general idea now. is this acceptable?

not quite happy with having freeform settings as extra attributes per level instead of having them on the same level as the other options, but putting them on the same level makes validation hard. if there's a way to query all freeform options of a submodule validation would be easy, but haven't found anything of the sort :(

edit: actually coming around to per-level settings. 🤔 could move the regular option definitions our and references those in checks too instead of somehow bending to module system to do it directly, but eh. this is fine as is, probably. just needs a better test now?
