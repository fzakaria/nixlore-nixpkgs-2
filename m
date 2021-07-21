From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] move-docs.sh: shellcheck 2166
Date: Wed, 21 Jul 2021 02:27:55 +0000
Message-ID: <130595.c883837034@nixpkgs.nixlore.dev>
In-Reply-To: <130595@nixpkgs.nixlore.dev>
References: <130595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130595#issuecomment-883837034
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I could be wrong here. It seems to me that the jobs targeting staging have a lower priority in the queue than the jobs targeting master. On another PR I am requesting the help from someone in the hydra team. I will make sure to confirm with them.
(In the previous PR I made, when targetting staging I remember it taking longer for the tests to be run, it might have been a coincidence).
