From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mailpit: init at 1.7.1
Date: Wed, 12 Jul 2023 11:01:15 +0000
Message-ID: <242829.c1632293772@nixpkgs.nixlore.dev>
In-Reply-To: <242829@nixpkgs.nixlore.dev>
References: <242829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242829#issuecomment-1632293772
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh! It appears the go modules derivation inherits nativeBuildInputs and preBuild, so it's trying to run the hook there. I didn't notice because I had a build cached before I added the npm stuff, and that cache was also copied to the community builder. D'oh!

I'll make a follow-up PR shortly.
