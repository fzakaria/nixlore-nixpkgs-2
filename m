From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.nats-python: init at 0.8.0, python3Packages.asyncio-nats-client: init at 0.11.4
Date: Tue, 06 Apr 2021 08:58:05 +0000
Message-ID: <118584.c813954431@nixpkgs.nixlore.dev>
In-Reply-To: <118584@nixpkgs.nixlore.dev>
References: <118584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118584#issuecomment-813954431
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Even with __darwinAllowLocalNetworking=true asyncio-nats-client's tests fail on macos 10.14:

Thanks for the feedback. The tests are starting `nats-server` to interact with as they are not mocked.
