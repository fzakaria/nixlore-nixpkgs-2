From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodePackages.intelephense: init at 1.7.1
Date: Thu, 28 Oct 2021 16:03:46 +0000
Message-ID: <143281.c953987445@nixpkgs.nixlore.dev>
In-Reply-To: <143281@nixpkgs.nixlore.dev>
References: <143281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143281#issuecomment-953987445
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is this acceptable or should it be overwritten with lib.licenses.unfree?

Great work, I wouldn't even have checked this. I did a quick check on the license and I think we want to overwrite meta.license to licenses.unfree here just to be on the safe side.
