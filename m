From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/privoxy: add https and settings options
Date: Tue, 09 Mar 2021 13:41:37 +0000
Message-ID: <115005.c793913862@nixpkgs.nixlore.dev>
In-Reply-To: <115005@nixpkgs.nixlore.dev>
References: <115005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115005#issuecomment-793913862
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The problem is that it doesn't support more than one forward definition.

You can just assign a list to any settings: that will be mapped to multiple definitions in the given order.

It's already shown in the examples/defaults of filterfile and actionsfile, but I should make a note in the `settings` description.
