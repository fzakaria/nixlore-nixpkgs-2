From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: programs.noisetorch.enable option doesn't add noisetorch package to environment.systemPackages
Date: Sat, 30 Jul 2022 19:05:01 +0000
Message-ID: <183069.c1200278278@nixpkgs.nixlore.dev>
In-Reply-To: <183069@nixpkgs.nixlore.dev>
References: <183069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/183069#issuecomment-1200278278
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I completely agree with you on that. #184027 should add it to `environment.systemPackages`, sadly the package does not contain a `.desktop` neither but that should be fixed with #184022
