From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] crater: init at 4.2.0
Date: Fri, 12 Nov 2021 21:39:14 +0000
Message-ID: <141822.c967610346@nixpkgs.nixlore.dev>
In-Reply-To: <141822@nixpkgs.nixlore.dev>
References: <141822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141822#issuecomment-967610346
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`gitea` used to do [something similar](https://github.com/NixOS/nixpkgs/blob/ab5d317d51564057dd0c3593eaee35d25bcdc281/nixos/modules/services/misc/gitea.nix#L525-L533) :worried:

Very unfortunately, you should probably use the `sqlite` binary to update this value in a script that runs on rebuilds... think about what happens the next time you run the garbage collector :exploding_head: I'm glad you caught this!
