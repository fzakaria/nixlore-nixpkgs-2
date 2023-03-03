From: "adrian-gierakowski" <adrian-gierakowski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl: better check that withPerl=false prevents perl reference
Date: Fri, 03 Mar 2023 07:06:16 +0000
Message-ID: <156776.c1453074778@nixpkgs.nixlore.dev>
In-Reply-To: <156776@nixpkgs.nixlore.dev>
References: <156776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156776#issuecomment-1453074778
X-GitHub-Login: adrian-gierakowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Rebase done!
> 
> I think the solution in [#19965 (comment)](https://github.com/NixOS/nixpkgs/issues/19965#issuecomment-1242707773) is better though.

Great, cause I already implemented it 😁
Will open a new PR soon. 

Should I drop the withPerl flag completely, or set it to false by default and use the replacement script and then allow people to set it to true if they do want the Perl based script for some reason?
