From: "lucperkins" <lucperkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] temporalite: init at 0.2.0
Date: Tue, 01 Nov 2022 15:19:31 +0000
Message-ID: <196163.c1298691479@nixpkgs.nixlore.dev>
In-Reply-To: <196163@nixpkgs.nixlore.dev>
References: <196163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196163#issuecomment-1298691479
X-GitHub-Login: lucperkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@viraptor Good call. I've done that on two specific tests here. I also add a `subPackages` attribute because it turns out that there's also an executable in `internal/copyright` that I assume we do _not_ want in the final package here.
