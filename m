From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cudatensor: Init at 1.2.2
Date: Thu, 18 Mar 2021 19:30:55 +0000
Message-ID: <116666.c802228563@nixpkgs.nixlore.dev>
In-Reply-To: <116666@nixpkgs.nixlore.dev>
References: <116666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116666#issuecomment-802228563
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm curious: do you actually have a use case to make use of multiple cudatoolkit versions or do you write the derivations for the older cudatoolkits for "completeness sake"?
I once thought about proposing to drop all but the most recent cudatoolkit because I managed to get the cudatoolkit 11 derivation pretty "clean", just because reducing the maintenance effort would be nice.
Up until now I have not experienced any problems where newer toolkits would cause any troubles.
