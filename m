From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rabbitmq-server: set explicit Elixir version to 1_12
Date: Thu, 30 Dec 2021 13:21:54 +0000
Message-ID: <152688.c1003026884@nixpkgs.nixlore.dev>
In-Reply-To: <152688@nixpkgs.nixlore.dev>
References: <152688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152688#issuecomment-1003026884
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can test the build and the integration test like this:

@ofborg build rabbitmq-server
@ofborg test rabbitmq
