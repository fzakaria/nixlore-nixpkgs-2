From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages: regenerate with node2nix 1.9.0
Date: Tue, 02 Feb 2021 19:37:00 +0000
Message-ID: <110813.c771921215@nixpkgs.nixlore.dev>
In-Reply-To: <110813@nixpkgs.nixlore.dev>
References: <110813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110813#issuecomment-771921215
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Of course unless you want to solve the problem yourself. I think I even know how to do quick fix it. I just felt it might be better to take this off your shoulders since this is quite a big PR even excluding that. Just let me know what you prefer.

a) you can just discard these changes and I'll take care of it separately
b) you can try to just remove `elmi-to-json` from calls like `patchBinwrap [elmi-to-json, elm-instrument] someDerivation`
c) I can open PR targeting this one during tomorrow so it can be merged together.

Personally I think a) makes most sense for you though as it minimizes surprises and delays and maximizes change of getting this merged soon.
