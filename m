From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audacity: switch to cmake to fix missing plug-ins
Date: Wed, 23 Dec 2020 19:41:28 +0000
Message-ID: <107465.r558195502@nixpkgs.nixlore.dev>
In-Reply-To: <107465@nixpkgs.nixlore.dev>
References: <107465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107465#pullrequestreview-558195502
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Please remove ``enableParallelBuilding = true;`` because cmake already sets this.
