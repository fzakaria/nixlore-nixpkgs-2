From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curtail: init at 1.3.0
Date: Tue, 17 May 2022 13:59:26 +0000
Message-ID: <173397.c1128907876@nixpkgs.nixlore.dev>
In-Reply-To: <173397@nixpkgs.nixlore.dev>
References: <173397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173397#issuecomment-1128907876
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Welcome!
I've cleaned up your derivation a little bit. You can apply my patch from here: https://pastebin.com/raw/ysPNHCgT
I'm not entirely sure about the strictDeps thing, and some python packages seem to use propagatedBuildInputs for everything that otherwise went into buildInputs, but maybe someone else knows more about that and can fix it for us.

Unfortunately I couldn't test the diff that I wrote (I don't have a gui nix machine), but I'm sure it should work since it's mostly stylistic changes.
