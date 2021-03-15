From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radarr: 0.2.0.1504 -> 3.0.2.4552
Date: Mon, 15 Mar 2021 23:17:00 +0000
Message-ID: <115938.c799824084@nixpkgs.nixlore.dev>
In-Reply-To: <115938@nixpkgs.nixlore.dev>
References: <115938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115938#issuecomment-799824084
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Generally we prefer to build from src if possible, even if it makes the derivation more complicated. 

As for the updates, the standard way to deal with derivations like that is to make a `passthrough.updateScript` and then r-ryantm will call that when trying to update it.
