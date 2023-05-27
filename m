From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Shouldn't environment.homeBinInPath put ~/bin at the end of $PATH instead?
Date: Sat, 27 May 2023 22:48:20 +0000
Message-ID: <93723.c1565722685@nixpkgs.nixlore.dev>
In-Reply-To: <93723@nixpkgs.nixlore.dev>
References: <93723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93723#issuecomment-1565722685
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not really _a decider_, but I'm closing since it sounds like there's some agreement that this is a ~wontfix. Happy to reopen if you disagree. 

(I guess one way to pursue this might be to add config that governs where this and the localbin equivalent get added to the PATH, and hash this out in the context of what the best default is.)
