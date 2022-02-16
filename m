From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] super-productivity: update electron to version 13, as 11 is EOL
Date: Wed, 16 Feb 2022 12:07:03 +0000
Message-ID: <158838.c1041422095@nixpkgs.nixlore.dev>
In-Reply-To: <158838@nixpkgs.nixlore.dev>
References: <158838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158838#issuecomment-1041422095
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, but if it's what we're suggesting to people running on the stable channel then why bother marking the electron package as insecure in the first place? Electron isn't even a user-facing program, so if we recommend people on stable to use NIXPKGS_ALLOW_INSECURE then the insecure warning would be useful for basically only people who use electron to develop apps, and these people are probably going to be the least touched by the insecure marking.
