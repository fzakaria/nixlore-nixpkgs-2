From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rabbitmq-sever build error caused by rabbitmqctl does not support Elixir 1.13.1
Date: Thu, 30 Dec 2021 10:56:28 +0000
Message-ID: <152576.c1002975929@nixpkgs.nixlore.dev>
In-Reply-To: <152576@nixpkgs.nixlore.dev>
References: <152576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152576#issuecomment-1002975929
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@keoko thanks for reporting! The right way to patch this is to go to `nixpkgs/pkgs/top-level/all-packages.nix`, find `rabbitmq-server`, and add a line like `elixir = elixir_1_12;` in its `{ ... }`. Do you want to give it a try and open a PR?
