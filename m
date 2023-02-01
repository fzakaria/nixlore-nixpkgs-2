From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.openstacksdk: 0.103.0 -> 1.0.0
Date: Wed, 01 Feb 2023 10:45:06 +0000
Message-ID: <213884.c1411849228@nixpkgs.nixlore.dev>
In-Reply-To: <213884@nixpkgs.nixlore.dev>
References: <213884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213884#issuecomment-1411849228
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

darwin is broken for a longer time, feel free to update the test exclusion for it, I don't have the time to debug this.

python 3.11 should be marked broken because a core openstack dependency does not work with it and it it probably going to take a bit until it is.
