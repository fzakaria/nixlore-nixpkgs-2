From: "DianaOlympos" <DianaOlympos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rabbitmq-server: 3.10.8 -> 3.11.2
Date: Tue, 17 Jan 2023 10:30:50 +0000
Message-ID: <200315.c1385175582@nixpkgs.nixlore.dev>
In-Reply-To: <200315@nixpkgs.nixlore.dev>
References: <200315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200315#issuecomment-1385175582
X-GitHub-Login: DianaOlympos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Agree with the merge. Erlang cross-compilation in nixpkgs has been broken for quite some time (i would like to have it for graviton2 instances in AWS) but I have never been able to figure out how to fix it. I spent a week on it, and I feel like I understand even less now than before the experiment. Cross-compilation in nixpkgs feels like there is no-one able to help us with that anymore. And it is not helped by the erlang bootstrap process being _fairly invovled_

I would love to take another stab at it, but I feel I need help from an expert in nixpkgs cross-compilation for that.
