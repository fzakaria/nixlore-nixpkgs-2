From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/mastodon: update service configuration
Date: Mon, 15 Feb 2021 16:55:21 +0000
Message-ID: <113031.c779345753@nixpkgs.nixlore.dev>
In-Reply-To: <113031@nixpkgs.nixlore.dev>
References: <113031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113031#issuecomment-779345753
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any idea to fix this error:
```
[error] 12367#12367: *436 upstream timed out (110: Unknown error) while reading response header from upstream, client: 2a0d:..., server: my_server, request: "GET /api/v1/streaming/? HTTP/1.1", upstream: "http://unix:/run/mastodon-streaming/streaming.socket/api/v1/streaming/?", host: "my_server"
```
