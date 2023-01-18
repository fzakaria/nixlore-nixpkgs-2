From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vikunja-api: 0.19.2 -> 0.20.1
Date: Wed, 18 Jan 2023 16:13:01 +0000
Message-ID: <198264.c1387327982@nixpkgs.nixlore.dev>
In-Reply-To: <198264@nixpkgs.nixlore.dev>
References: <198264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198264#issuecomment-1387327982
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar Please migrate to `services.vikunja.settings.database`, which we also use in our NixOS test.

Our nixos integration tests also seem to pass now.
