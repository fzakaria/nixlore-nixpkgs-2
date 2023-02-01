From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gpg-agent user services do not work anymore, making it unusable as a ssh-agent
Date: Wed, 01 Feb 2023 13:34:55 +0000
Message-ID: <213794.c1412067992@nixpkgs.nixlore.dev>
In-Reply-To: <213794@nixpkgs.nixlore.dev>
References: <213794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213794#issuecomment-1412067992
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You cannot use the gpg agent with ssh support and the normal ssh agent.

Also are you changing the gpg home directory (``.gnupg``) due to weird expectations in gnupg this is not supported if you want to use the agent.

> albeit possibly missing the pinentry program configuration?

Yes, this is expected.
