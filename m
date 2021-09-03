From: "cprussin" <cprussin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aioesphomeapi: 7.0.0 -> 8.0.0
Date: Fri, 03 Sep 2021 01:19:06 +0000
Message-ID: <135669.c912177954@nixpkgs.nixlore.dev>
In-Reply-To: <135669@nixpkgs.nixlore.dev>
References: <135669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135669#issuecomment-912177954
X-GitHub-Login: cprussin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fabaff unless i'm missing something 8.0.0 is incompatible with the current release of home-assistant that's in nixpkgs (nixpkgs has 2021.8.8, but necessary changes to support aioesphomeapi 8.0.0 is unreleased in https://github.com/home-assistant/core/pull/55206).  Thus, this change causes aioesphomeapi to be broken for home-assistant, until home-assistant cuts a new release and that release makes it into nixpkgs.  Should this be reverted until then?
