From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mindustry: propagate more runtime depends
Date: Sat, 30 Apr 2022 20:46:06 +0000
Message-ID: <171027.c1114051454@nixpkgs.nixlore.dev>
In-Reply-To: <171027@nixpkgs.nixlore.dev>
References: <171027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171027#issuecomment-1114051454
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think it makes a difference here since this is basically a leaf package that nobody will depend on... but how would you feel about implementing this using e.g. a text file in $out/... or something along those lines instead of "abusing" propagatedBuildInputs (which has additional semantics you don't need)? It seems cleaner to me, but tbf that's really nitpicking :)
