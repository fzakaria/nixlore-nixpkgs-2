From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vimPlugins.coq_nvim needs aditional handling
Date: Sun, 17 Apr 2022 22:49:02 +0000
Message-ID: <168928.c1100961998@nixpkgs.nixlore.dev>
In-Reply-To: <168928@nixpkgs.nixlore.dev>
References: <168928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168928#issuecomment-1100961998
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What about using `propagatedBuildInputs` for the python dependencies of the plugins? Is this already supported by the wrapper?
