From: "queezle42" <queezle42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/greetd: Add greetd module
Date: Fri, 02 Apr 2021 19:38:46 +0000
Message-ID: <118294.c812680971@nixpkgs.nixlore.dev>
In-Reply-To: <118294@nixpkgs.nixlore.dev>
References: <118294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118294#issuecomment-812680971
X-GitHub-Login: queezle42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have implemented the `greeter`-user. This reduces the minimal configuration, while still preserving all configuration options, so I think this is a useful addition.

Is the username `greeter` acceptable (it comes from from the greetd documentation) or should it be namespaced to greetd, e.g. `greetd-greeter`?
