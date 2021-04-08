From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Deselect specific test case in specific file using pytestCheckHook
Date: Thu, 08 Apr 2021 01:30:28 +0000
Message-ID: <118770.c815380941@nixpkgs.nixlore.dev>
In-Reply-To: <118770@nixpkgs.nixlore.dev>
References: <118770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118770#issuecomment-815380941
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there a need for this option outside of home-assistant? I can't remember seeing deselect anywhere in nixpkgs yet and right now we would just disable all tests with that name ignoring the extra ones.

It is unclear to me how many tests we have accidentally disabled, because they share the same name, but there is certainly `n > 1` within nixpkgs.

People most likely jump onto the `disabledTests` or, before that existed, the `-k test_foo` bandwagon without thinking too much about the possible side-effects.
