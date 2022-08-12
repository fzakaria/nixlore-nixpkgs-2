From: "aherrmann" <aherrmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] verible: init at 0.0-2172-g238b6df6
Date: Fri, 12 Aug 2022 15:30:25 +0000
Message-ID: <186224.r1071263313@nixpkgs.nixlore.dev>
In-Reply-To: <186224@nixpkgs.nixlore.dev>
References: <186224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186224#pullrequestreview-1071263313
X-GitHub-Login: aherrmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM.

I suspect the MacOS issue can be resolved by a dedicated fetchAttrs hash for MacOS. E.g. as done [here](https://github.com/NixOS/nixpkgs/blob/881ea516cf552fbb159aed4462873762a8297409/pkgs/development/python-modules/tensorflow/default.nix#L367-L370).
