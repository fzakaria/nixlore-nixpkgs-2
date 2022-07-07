From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radioboat: init at 0.2.1
Date: Thu, 07 Jul 2022 01:02:36 +0000
Message-ID: <179893.c1176918556@nixpkgs.nixlore.dev>
In-Reply-To: <179893@nixpkgs.nixlore.dev>
References: <179893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179893#issuecomment-1176918556
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please, add:
* Version, as it is hardcoded, use:
  `substituteInPlace cmd/root.go --replace "v0.0.1" "v${version}"`
* Test for version & simple execution (--help)
