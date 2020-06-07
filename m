From: "RaghavSood" <RaghavSood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dgraph: 1.0.17 -> 20.03.03
Date: Sun, 07 Jun 2020 07:46:42 +0000
Message-ID: <89719.c640172582@nixpkgs.nixlore.dev>
In-Reply-To: <89719@nixpkgs.nixlore.dev>
References: <89719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89719#issuecomment-640172582
X-GitHub-Login: RaghavSood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zowoq Indeed, I just commented on that one too!

I think moving to 20.03.03 makes sense since it is the default version advertised by the installation docs on dgraph's website [here](https://dgraph.io/downloads)

Alternatively, we could split into 1.2.5 as default and have 20.03.03 as dgraph_20_03, as many other multiversion packages do
