From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mosquitto: use multiple outputs
Date: Wed, 17 May 2023 12:17:19 +0000
Message-ID: <228138.c1551288224@nixpkgs.nixlore.dev>
In-Reply-To: <228138@nixpkgs.nixlore.dev>
References: <228138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228138#issuecomment-1551288224
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry about the delay! I have, since creating the PR, successfully been using this multi-output mosquitto for some work software that only use the library output. That software runs in a docker container so I wanted to keep the size down.

Building `nixosTests.mosquitto` with this change also succeeds. I don't know of any other test that exercises mosquitto.

Edit: That said, I don't need this merged urgently. I think it would be best to wait until after the 23.05 branch-off.
