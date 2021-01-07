From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/redshift: use config file instead of passing parameters
Date: Thu, 07 Jan 2021 04:14:59 +0000
Message-ID: <108625.r563199738@nixpkgs.nixlore.dev>
In-Reply-To: <108625@nixpkgs.nixlore.dev>
References: <108625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108625#pullrequestreview-563199738
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks fine to me. Not quite sure what about the gamma configuration though, it looks like it needs an external dependency (`gammastep`) to work, though if it doesn't break the configuration parsing it's probably fine (though it will probably fall under unexpected behavior).

Nothing else for me to note except nitpicks which probably don't matter. Doesn't break system evaluation on my end.

You can probably put the entire configuration inside `extraConfig` but I don't think it would provide any extra benefit unless you are using `nixos-option` to view the attribute set.

Reviewed-by: eadwu <eadwu@users.noreply.github.com>
