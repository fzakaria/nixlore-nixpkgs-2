From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rc: update 1.7.4 -> unstable-2021-08-03
Date: Wed, 04 May 2022 18:40:19 +0000
Message-ID: <171301.c1117678412@nixpkgs.nixlore.dev>
In-Reply-To: <171301@nixpkgs.nixlore.dev>
References: <171301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171301#issuecomment-1117678412
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hmm... I guess yacc was deprecated in favor of bison or byacc at some point but I don't understand why it only raises flags during submission and not on my box... well, whatever. I'll resubmit after trying both out first.

edit: went with byacc since bison was throwing a few warnings.
