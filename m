From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mattermost service fails to build in pure evaluation mode (e.g. with flakes)
Date: Sun, 31 Jan 2021 09:10:30 +0000
Message-ID: <111076.c770350913@nixpkgs.nixlore.dev>
In-Reply-To: <111076@nixpkgs.nixlore.dev>
References: <111076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111076#issuecomment-770350913
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, this is importing from a derivation and within Nixpkgs that is considered a bug. Either `config.json` is included in the Nixpkgs repo, or `defaultConfig` is created explicitly.
