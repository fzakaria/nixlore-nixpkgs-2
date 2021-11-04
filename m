From: "itihas" <itihas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/apache-kafka: add mirrormaker options
Date: Thu, 04 Nov 2021 07:08:22 +0000
Message-ID: <142078.c960506892@nixpkgs.nixlore.dev>
In-Reply-To: <142078@nixpkgs.nixlore.dev>
References: <142078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142078#issuecomment-960506892
X-GitHub-Login: itihas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> do you mind including a trivial test? even something as simple as launching an instance, and showing a port was bound is quite beneficial from a review perspective

done; I added to the existing nixos/tests/kafka.nix. The service now mirrors a topic to a second kafka cluster, where the message must show up.
