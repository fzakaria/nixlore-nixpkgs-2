From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] savvycan: init at v208
Date: Sun, 16 Apr 2023 15:34:49 +0000
Message-ID: <226008.c1510414832@nixpkgs.nixlore.dev>
In-Reply-To: <226008@nixpkgs.nixlore.dev>
References: <226008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226008#issuecomment-1510414832
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A v prefix in tags is common, but usually the version is just the number.

In nixpkgs we require the version to start with a digit: https://nixos.org/manual/nixpkgs/stable/index.html#sec-package-naming "The version attribute must start with a digit"

Finally, "init at x" and "x -> y" should match the version attribute: https://nixos.org/manual/nixpkgs/stable/index.html#submitting-changes-making-patches "init at version"

If the "V" wasn't static and was actually needed to differentiate between versions (for example "V1.2.3" and "W1.2.3") then it would be another story, and we'd have to find a way to express it in `version`. Usually letters are at the end though :) ("1.2.3a", "1.2.3b")
