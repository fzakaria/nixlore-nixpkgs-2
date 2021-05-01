From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Empty list leads to non-existent CapabilityBoundingSet
Date: Sat, 01 May 2021 18:40:24 +0000
Message-ID: <120617.c830676418@nixpkgs.nixlore.dev>
In-Reply-To: <120617@nixpkgs.nixlore.dev>
References: <120617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/120617#issuecomment-830676418
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Two ideas:

* make the type `nonEmptyListOf str` (only prevents bad configurations) or
* merge lists into one and then turn into `" "`-separated string (does that work for every option?)
