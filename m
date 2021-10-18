From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: 249.4 -> 249.5
Date: Mon, 18 Oct 2021 15:07:40 +0000
Message-ID: <142024.c945873356@nixpkgs.nixlore.dev>
In-Reply-To: <142024@nixpkgs.nixlore.dev>
References: <142024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142024#issuecomment-945873356
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I successfully ran the `nixosTests.systemd{-analyze,-confinement,-cryptenroll,-networkd*}` tests.

I couldn't run `nixosTests.systemd` due to `python3.9-watchdog-2.1.6` being broken currently on staging.
