From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/44] python310Packages.google-*: mass update
Date: Sun, 28 Aug 2022 12:34:37 +0000
Message-ID: <187800.c1229448045@nixpkgs.nixlore.dev>
In-Reply-To: <187800@nixpkgs.nixlore.dev>
References: <187800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187800#issuecomment-1229448045
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The apache-beam failure breaks a lot of stuff though. Would that be a difficult fix?

It relies on scikit-learn. How about moving apache-beam out of pythonPackages?
