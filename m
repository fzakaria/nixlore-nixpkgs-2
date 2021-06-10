From: "zhulik" <zhulik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aiotractive: init at 0.5.1
Date: Thu, 10 Jun 2021 18:24:59 +0000
Message-ID: <126328.c858872392@nixpkgs.nixlore.dev>
In-Reply-To: <126328@nixpkgs.nixlore.dev>
References: <126328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126328#issuecomment-858872392
X-GitHub-Login: zhulik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey there, the author of the module and the integration here. I don't think you need to create a package for it because it's an optional dependency for hass and is not required for installing it. Hass will automatically install the module in the deps subdirectory only when the user adds the corresponding integration
