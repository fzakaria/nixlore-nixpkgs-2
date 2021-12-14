From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] geant4: 10.7.1 -> 11.0.0
Date: Tue, 14 Dec 2021 20:44:20 +0000
Message-ID: <150129.c993973969@nixpkgs.nixlore.dev>
In-Reply-To: <150129@nixpkgs.nixlore.dev>
References: <150129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150129#issuecomment-993973969
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@OmnipotentEntity Your `PYTHON_VERSION_*` were expanded inside double quotes to empty strings, which is what bash does silently by default.
