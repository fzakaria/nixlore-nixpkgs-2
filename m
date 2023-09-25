From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/{sudo,-rs}: revert sudo-rs, make own module
Date: Mon, 25 Sep 2023 17:02:55 +0000
Message-ID: <256491.c1734142248@nixpkgs.nixlore.dev>
In-Reply-To: <256491@nixpkgs.nixlore.dev>
References: <256491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256491#issuecomment-1734142248
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It has been brought to me that this PR caused issues again because it prevents evaluation of NixOS systems.

See https://buildkite.com/tvl/depot/builds/26764#018acc79-bb62-4dc3-856f-9cad3f64ec9b — I don't know yet what is the root cause as I am busy.
