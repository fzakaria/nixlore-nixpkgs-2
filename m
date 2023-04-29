From: "savyajha" <savyajha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radianWrapper: Explicitly set R_HOME and always have R in buildInputs
Date: Sat, 29 Apr 2023 06:09:26 +0000
Message-ID: <226447.c1528678937@nixpkgs.nixlore.dev>
In-Reply-To: <226447@nixpkgs.nixlore.dev>
References: <226447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226447#issuecomment-1528678937
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jbedo: I've added `--set R_HOME ${R}/lib/R` to the wrapper. I've tested it out on a couple of machines and it works for me on both. However, this error does tend to pop up arbitrarily in my experience so please have a look and see if this works for you now.
