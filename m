From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [21.11] nats-server: add patch for CVE-2022-24450
Date: Sun, 20 Feb 2022 17:53:27 +0000
Message-ID: <160521.c1046289057@nixpkgs.nixlore.dev>
In-Reply-To: <160521@nixpkgs.nixlore.dev>
References: <160521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160521#issuecomment-1046289057
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

2.7.2 will soon be in unstable. Merging this patch for backport as it seems it can be supported with no user-facing changes. Users specifically interested in the latest JetStream should look at getting nats from unstable branches instead.
