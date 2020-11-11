From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glimpse: init at 0.2.0
Date: Wed, 11 Nov 2020 13:42:36 +0000
Message-ID: <103288.c725429954@nixpkgs.nixlore.dev>
In-Reply-To: <103288@nixpkgs.nixlore.dev>
References: <103288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103288#issuecomment-725429954
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pushed aa96bd294b2 to https://github.com/NixOS/nixpkgs/pull/103361, which should allow `gimpPlugins.overrideScope (final: prev: { gimp = glimpse; })`. But not sure how much sense it makes since Glimpse is expected to diverge from GIMP.
