From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bc-decaf: linphone-4.4.1-> unstable-2022-07-20
Date: Fri, 10 Mar 2023 12:43:41 +0000
Message-ID: <220420.c1463752372@nixpkgs.nixlore.dev>
In-Reply-To: <220420@nixpkgs.nixlore.dev>
References: <220420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220420#issuecomment-1463752372
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs like any other package distribution undoes vendoring wherever possible otherwise we could not guarantee that not 25 versions of some library are used and some are old and unpatched.



> On version naming: The previous name ("linphone-4.4.1") was an attempt on my part to make it explicit that bc-decaf should closely follow the versions of Linphone Desktop. (Which apparently failed.)

The contributing guide has a paragraph how versioning is done and the change is indeed how we do it.
