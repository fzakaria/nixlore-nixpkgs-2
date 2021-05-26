From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] brscan5: init at 1.2.6-0
Date: Wed, 26 May 2021 00:18:40 +0000
Message-ID: <123426.c848365552@nixpkgs.nixlore.dev>
In-Reply-To: <123426@nixpkgs.nixlore.dev>
References: <123426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123426#issuecomment-848365552
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the unsupported model spec (`"MFC-7860DW"` which is the actual model for my scanner HW), I was able to launch a scan of the flatbed and surprisingly still get a nice output using my usual scan soft.

Even more surprisingly likewise with support mode spec ("ADS-1200" that does not correspond to my HW). I would assume it fallback to a generic default scanner mode and one has to delve deeper into the model specific features in order to see a difference.

To me, this works perfectly. It now has been shown to work with another brother network scanner.
