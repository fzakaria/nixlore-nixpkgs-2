From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [gitlab-runner] `services.gitlab-runner.services.<name>.registrationConfigFile` ends up in the nix store
Date: Wed, 03 Feb 2021 13:25:42 +0000
Message-ID: <111746.c772504240@nixpkgs.nixlore.dev>
In-Reply-To: <111746@nixpkgs.nixlore.dev>
References: <111746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111746#issuecomment-772504240
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes, but there should be a check that this doesn't happen. It's still an information disclosure.

I could add a warning if `registrationConfigFile` is in `/nix/store`. This will still allow doing whatever user wants to. Should I open pull-request with this change?
