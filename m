From: "marcusramberg" <marcusramberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] promexplorer: init at 0.0.3
Date: Thu, 06 Apr 2023 05:56:20 +0000
Message-ID: <224854.c1498530614@nixpkgs.nixlore.dev>
In-Reply-To: <224854@nixpkgs.nixlore.dev>
References: <224854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224854#issuecomment-1498530614
X-GitHub-Login: marcusramberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > bit annoying that we have to add the Security lib for Darwin, wonder if it would be possible to make a wrapper to make it less ugly 🤔
> 
> 
> 
> Security is just a library and explicit including is totally OK here, why do you need any wrapper?

I just meant that since it now seems we need to include it with any nim based app to support Darwin, maybe it could be included in the nim builder or something. But maybe that's not feasible / desirable.
