From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: df location
Date: Fri, 02 Oct 2020 18:13:45 +0000
Message-ID: <99387.c702882951@nixpkgs.nixlore.dev>
In-Reply-To: <99387@nixpkgs.nixlore.dev>
References: <99387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99387#issuecomment-702882951
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Though I don't think it's necessary here, for cases like this you can probably make oneliner repros using nix-shell to get the appropriate packages in scope and then using --run to run the language's interpreter with an argument that is the script.
