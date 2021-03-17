From: "cab404" <cab404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Broken Nixops builds when documentation is enabled
Date: Wed, 17 Mar 2021 21:35:19 +0000
Message-ID: <116668.c801458760@nixpkgs.nixlore.dev>
In-Reply-To: <116668@nixpkgs.nixlore.dev>
References: <116668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116668#issuecomment-801458760
X-GitHub-Login: cab404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27 Yup, your solution works!
I guess the only thing left to find out is why `eval` in nixops is done via system nixpkgs)
