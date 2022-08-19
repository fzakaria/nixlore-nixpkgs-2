From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django_4: enable tests
Date: Fri, 19 Aug 2022 12:45:35 +0000
Message-ID: <177213.c1220634525@nixpkgs.nixlore.dev>
In-Reply-To: <177213@nixpkgs.nixlore.dev>
References: <177213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177213#issuecomment-1220634525
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Infinite recursion in `checkInputs` via selenium → trio → jedi → django (again in `checkInputs`).
