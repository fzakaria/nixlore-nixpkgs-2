From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: standardise attrset type syntax
Date: Mon, 30 Jan 2023 21:26:27 +0000
Message-ID: <213650.r1276063515@nixpkgs.nixlore.dev>
In-Reply-To: <213650@nixpkgs.nixlore.dev>
References: <213650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213650#pullrequestreview-1276063515
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also see we have two different forms for saying "this attribute in the set has a specific value type", which of these is preferred?
- `nameValuePair :: String -> Any -> { name :: String; value :: Any; }`
- `nameValuePair :: String -> Any -> { name = String; value = Any; }`
