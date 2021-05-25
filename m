From: "critbase" <critbase@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kotlin-language-server: init at 1.1.1
Date: Tue, 25 May 2021 03:19:01 +0000
Message-ID: <118348.c847498149@nixpkgs.nixlore.dev>
In-Reply-To: <118348@nixpkgs.nixlore.dev>
References: <118348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118348#issuecomment-847498149
X-GitHub-Login: critbase
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@futile I added most of your suggestions. I also fixed an issue I overlooked when the JDK/Java isn't available in `PATH`; `kotlin-language-server` errors out without it.
