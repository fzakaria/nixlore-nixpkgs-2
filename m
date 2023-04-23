From: "yorickvP" <yorickvP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rabbitmq-server: 3.10.8 -> 3.11.2
Date: Sun, 23 Apr 2023 09:51:14 +0000
Message-ID: <200315.c1519016188@nixpkgs.nixlore.dev>
In-Reply-To: <200315@nixpkgs.nixlore.dev>
References: <200315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200315#issuecomment-1519016188
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

RabbitMQ 3.11 is not backwards compatible with earlier versions. Steps should be taken before upgrading. https://blog.rabbitmq.com/posts/2022/07/required-feature-flags-in-rabbitmq-3.11/

Please write a release note.
