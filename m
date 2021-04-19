From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/test/prometheus-exporters/bird: fix race condition
Date: Mon, 19 Apr 2021 20:44:02 +0000
Message-ID: <119498.c822772373@nixpkgs.nixlore.dev>
In-Reply-To: <119498@nixpkgs.nixlore.dev>
References: <119498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119498#issuecomment-822772373
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Odd, for me it works. It was racy because the bird socket wouldn't be there yet sometimes.
