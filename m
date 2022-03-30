From: "buckley310" <buckley310@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] burpsuite: 2021.12 -> 2022.2.4
Date: Wed, 30 Mar 2022 18:06:46 +0000
Message-ID: <166448.c1083453013@nixpkgs.nixlore.dev>
In-Reply-To: <166448@nixpkgs.nixlore.dev>
References: <166448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166448#issuecomment-1083453013
X-GitHub-Login: buckley310
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The integrated browser could be made to work with `buildFHSUserEnv`, but then this package would contain a browser that needs to be kept updated and backported, and I'm not sure the tradeoff is worth it.
