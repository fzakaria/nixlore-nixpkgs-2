From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discord (ordinary) with openasar doesn't work
Date: Fri, 06 Jan 2023 02:21:49 +0000
Message-ID: <208749.c1373056522@nixpkgs.nixlore.dev>
In-Reply-To: <208749@nixpkgs.nixlore.dev>
References: <208749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208749#issuecomment-1373056522
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm. If that is the case, then this does seem to be a flaw with how OpenAsar is handled Nix-side then.
I'm not really sure how that could be fixed, though, outside of trying to run Discord during/before the build to generate the necessary files, which seems... bad.
