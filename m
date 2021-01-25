From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] beam-packages: move wxSupport arg up to package set, add beam_nox
Date: Mon, 25 Jan 2021 02:21:38 +0000
Message-ID: <107394.r575029417@nixpkgs.nixlore.dev>
In-Reply-To: <107394@nixpkgs.nixlore.dev>
References: <107394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107394#pullrequestreview-575029417
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

Just as an aside. I checked a little bit around rabbitmq-server. I couldn't find the commit where erlang was set to erlang_nox. It wasn't there at the beginning. I tested on my machine, and rabbitmq-server builds fine with normal erlang. I checked the docs and it doesn't say anything about a specific version of erlang. I really can't figure out why rabbitmq-server wants to _nox version. If anyone knows, I would be interested.

Reviewed-by: happysalada <happysalada@users.noreply.github.com>
