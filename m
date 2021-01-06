From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] python38Packages.cffi: fix tests
Date: Wed, 06 Jan 2021 12:57:07 +0000
Message-ID: <108531.r562688060@nixpkgs.nixlore.dev>
In-Reply-To: <108531@nixpkgs.nixlore.dev>
References: <108531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108531#pullrequestreview-562688060
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

python38Packages.cffi tests became broken on staging when #108430 (commited to staging) met with e1ed9b3b0851b95d3e82fb1085a121531c32a42a (commited to staging-next) in 2f7fa4bb8887cc90f72a2b9173b603c9af9d62ea. The right fix is to restore the patch for 3.8.6 and remove when updating to 3.8.7.
