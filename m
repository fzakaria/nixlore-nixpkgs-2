From: "armijnhemel" <armijnhemel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.packageurl: init at 0.9.4
Date: Thu, 18 Feb 2021 17:04:27 +0000
Message-ID: <113597.c781492894@nixpkgs.nixlore.dev>
In-Reply-To: <113597@nixpkgs.nixlore.dev>
References: <113597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113597#issuecomment-781492894
X-GitHub-Login: armijnhemel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Because of the way it's organized under pythonPackages, the attribute name that will be used in nixpkgs for this will be `python3Packages.packageurl-python`, or `python38Packages.packageurl-python` or something like that (e.g. the names that the bot shows in its comment), depending on the version of python. Given that, I think the convention would normally be to write the attribute name as just `packageurl`, so that it's `python3Packages.packageurl` without the extra "-python". And then the commit message should also be changed to `python3Packages.packageurl: init at 0.9.4`. Also, perhaps you can reduce the description down to 1 sentence?

The package description *is* already one sentence (copied from the upstream project). I will remove the dot so it is more clear. The official package name seems to be "packageurl-python" so that's why I used it instead of simply "packageurl". I am agnostic about the name.
