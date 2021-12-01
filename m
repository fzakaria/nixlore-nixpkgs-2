From: "michaeladler" <michaeladler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.shtab: init at 1.4.2
Date: Wed, 01 Dec 2021 07:39:48 +0000
Message-ID: <145481.c983371147@nixpkgs.nixlore.dev>
In-Reply-To: <145481@nixpkgs.nixlore.dev>
References: <145481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145481#issuecomment-983371147
X-GitHub-Login: michaeladler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > the tests invoke bash and this version of bash does not come with completion features (compgen not found).
> 
> Please try bashInteractive.

Thanks, that was great advice and fixed the tests! I have updated the MR now.
