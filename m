From: "joee" <joee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to perform a docker login on an AWS ECR repository
Date: Wed, 07 Sep 2022 21:57:04 +0000
Message-ID: <151920.c1239946380@nixpkgs.nixlore.dev>
In-Reply-To: <151920@nixpkgs.nixlore.dev>
References: <151920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151920#issuecomment-1239946380
X-GitHub-Login: joee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be explicit: Removing `{"credsStore": "ecr-login"}` from ~/.docker/config.json solved the problem for me.
