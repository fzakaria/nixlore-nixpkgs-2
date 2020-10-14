From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] make-desktopitem: refactoring, documentation and improvement
Date: Wed, 14 Oct 2020 10:31:43 +0000
Message-ID: <91790.c708314389@nixpkgs.nixlore.dev>
In-Reply-To: <91790@nixpkgs.nixlore.dev>
References: <91790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91790#issuecomment-708314389
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Wait, now that I think about it: With the true instead of "true" change we might actually be introducing type errors. We need to find them and fix them in affected packages.

But why should it? We only only change the type of the default value, but the value itself still can be of *any* type.

But yes, maybe some beefy machine should run `nixpkgs-review pr 91790` again to see if no packages broke in the meantime.
