From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can Systemd 247 "credentials" logic solve secret management for us?
Date: Thu, 03 Jun 2021 08:55:43 +0000
Message-ID: <102397.c853706292@nixpkgs.nixlore.dev>
In-Reply-To: <102397@nixpkgs.nixlore.dev>
References: <102397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102397#issuecomment-853706292
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>It seems that some settings like db passwords are most often read from env vars

That is very common in Docker, maybe they made it popular.

e.g. https://github.com/docker-library/docs/blob/6b9b7ee305a055ecfe0c9c0b772bc2da176d736e/postgres/README.md#start-a-postgres-instance

it might be OK inside a container, but we should use files

thank you for bringing this topic forward!
