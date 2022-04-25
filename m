From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomachine-client: Added nomachine server and rename to nomachine
Date: Mon, 25 Apr 2022 12:42:30 +0000
Message-ID: <153072.c1108521083@nixpkgs.nixlore.dev>
In-Reply-To: <153072@nixpkgs.nixlore.dev>
References: <153072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153072#issuecomment-1108521083
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've updated my fork with the following changes. Feel free to pull them in.

- Format and refactor for readability
  Refactor some parts of the code and format it with [nixpkgs-fmt](https://github.com/nix-community/nixpkgs-fmt). The code formatting done by Alejandra seems a bit odd and non-standard.

- Add support for lists in settings

- Restart server when config files are changed

- Add quotes around all config file strings
  Seems like all strings can have optional quotes, so let's just always add them.
