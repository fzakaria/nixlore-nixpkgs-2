From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 20.09 getting warnings from mandb
Date: Thu, 03 Dec 2020 18:03:37 +0000
Message-ID: <100288.c738183134@nixpkgs.nixlore.dev>
In-Reply-To: <100288@nixpkgs.nixlore.dev>
References: <100288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100288#issuecomment-738183134
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you don't care about man completion, you can turn it off using `documentation.man.generateCaches = lib.mkForce false;`
There's no other way besides changing the NixOS module. I should probably suppress the output completely, it's not really useful.
