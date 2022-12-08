From: "skeuchel" <skeuchel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coq_kernel: init at 1.6.0
Date: Thu, 08 Dec 2022 09:52:48 +0000
Message-ID: <171202.c1342401243@nixpkgs.nixlore.dev>
In-Reply-To: <171202@nixpkgs.nixlore.dev>
References: <171202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171202#issuecomment-1342401243
X-GitHub-Login: skeuchel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just pushed a commit adding a definitionWithPackages function.

That should be pretty useful. Pinning versions is common in this space, so could you also make the coq version configurable? I would like to pass say `coq_8_15` along with some `coqPackages_8_15`. I will test it again after that, and then it should be ready before more feature creep sets in ;)
