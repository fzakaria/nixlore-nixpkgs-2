From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/programs.maven: add basic config to add package and set env variables
Date: Wed, 06 Oct 2021 13:43:09 +0000
Message-ID: <137323.c936260817@nixpkgs.nixlore.dev>
In-Reply-To: <137323@nixpkgs.nixlore.dev>
References: <137323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137323#issuecomment-936260817
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Some conflicting information about how M2 and M2_HOME are deprecated (for Maven 2 & Maven 3).
> 
> I don't think doing this at the module level for NixOS makes sense -- it should be at the package level itself since you can have multiple Maven versions installed -- each one should have the correct M2 or M2_HOME setup

I agree. My main use case is Intellij, I don't want to use the bundled default one since that one can be behind. I'll create a PR for the Iintellij package itself.
