From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: strictDeps breaks libs in checkInputs
Date: Sat, 02 Apr 2022 17:37:18 +0000
Message-ID: <161570.c1086686837@nixpkgs.nixlore.dev>
In-Reply-To: <161570@nixpkgs.nixlore.dev>
References: <161570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/161570#issuecomment-1086686837
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, so most/all of the python stuff that is not the setup hook should stay `checkInputs` as that goes back to being `buildInputs`.
