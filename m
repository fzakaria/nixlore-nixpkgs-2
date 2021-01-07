From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/redshift: use config file instead of passing parameters
Date: Thu, 07 Jan 2021 12:14:23 +0000
Message-ID: <108625.c756080668@nixpkgs.nixlore.dev>
In-Reply-To: <108625@nixpkgs.nixlore.dev>
References: <108625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108625#issuecomment-756080668
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Commit 36156ba adds support for setting `gamma-{day,night} = "0.8:0.7:0.8"` (actually any string, not going to validate the format) so the user can set the gamma by channel like available here: https://github.com/jonls/redshift/blob/master/redshift.conf.sample#L39-L40. Also improves type checking in `extraConfig`.

I think this PR is pretty much ready to merge.

> see #50979 for prior art

Huh... I think this other proposal is kinda abandoned? Well, if the original author still wants to merge I am okay with it too, but I think this PR is ready to merge and the other one still needs some fixes right?

Anyway, it helped to improve the types of `extraConfig`, so I am not complaining either.
