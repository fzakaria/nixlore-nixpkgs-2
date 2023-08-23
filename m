From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dronecan: init at 1.0.25
Date: Wed, 23 Aug 2023 14:27:17 +0000
Message-ID: <249525.c1690067224@nixpkgs.nixlore.dev>
In-Reply-To: <249525@nixpkgs.nixlore.dev>
References: <249525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249525#issuecomment-1690067224
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please squash the commits. For adding a new package it's preferred to not include all changes made during the review.

```bash
python311Packages.dronecan: init at 1.0.25
```

Using `python311Packages.` instead of `python3Packages.`will trigger the CI to build the package.
