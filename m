From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: docker-compose breaks poetry2nix's interpreter
Date: Thu, 20 Jan 2022 23:35:00 +0000
Message-ID: <155835.c1018020993@nixpkgs.nixlore.dev>
In-Reply-To: <155835@nixpkgs.nixlore.dev>
References: <155835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155835#issuecomment-1018020993
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nothing related to docker-compose but a general thing that combing a program which uses buildPythonApplication and a pythonEnv don't work in nix-shell. Try adding docker-compose to poetry2nix.
