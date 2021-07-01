From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: keycloak module cannot be built
Date: Thu, 01 Jul 2021 12:32:19 +0000
Message-ID: <128757.c872207368@nixpkgs.nixlore.dev>
In-Reply-To: <128757@nixpkgs.nixlore.dev>
References: <128757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128757#issuecomment-872207368
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, the instance is a minimal thing with no external dependencies. The jboss script puts the database config in place. If you were able to build the config for the tests, there shouldn't be any issues starting or running the instance on your machine, since that part of the process is identical. What probably differs is the generated jboss script. A copy of it, your config and the complete build output would be helpful here. Can you try to reproduce this in a way that doesn't reveal any sensitive details and submit it?
