From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: Allow setting the transient hostname via DHCP
Date: Mon, 22 Jun 2020 21:37:54 +0000
Message-ID: <91232.r435292129@nixpkgs.nixlore.dev>
In-Reply-To: <91232@nixpkgs.nixlore.dev>
References: <91232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91232#pullrequestreview-435292129
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I didn't test this yet, but this needs to:

 - direct staging
 - be added to the release notes
 - be added to the tests (running `hostnamectl set-hostname --transient foobar` on a host with a config allowing it, and one ensuring it fails on another)
