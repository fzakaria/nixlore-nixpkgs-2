From: "marcus7070" <marcus7070@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python37Packages, python38Packages spyder and spyder_3 cannot be build.
Date: Thu, 25 Jun 2020 11:52:50 +0000
Message-ID: <91484.c649493947@nixpkgs.nixlore.dev>
In-Reply-To: <91484@nixpkgs.nixlore.dev>
References: <91484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91484#issuecomment-649493947
X-GitHub-Login: marcus7070
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @rowanG077. I think this is the problem here: https://github.com/NixOS/nixpkgs/commit/27f0dabfbfbc15a4233827f08fa36e725f27ca54
I've added `toml` to `propagatedBuildInputs` and it's back to working. I'll make a PR in a minute.
