From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elixir: 1.12.1 -> 1.12.2
Date: Sat, 10 Jul 2021 12:40:58 +0000
Message-ID: <129094.c877631468@nixpkgs.nixlore.dev>
In-Reply-To: <129094@nixpkgs.nixlore.dev>
References: <129094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129094#issuecomment-877631468
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Those commits are from June 1st where the release was made on July first. Are those only on master ? (just curious, feel free to ignore if you're busy).
I just had a quick look, but it seems pleroma is running on elixir 1.9
https://git.pleroma.social/pleroma/pleroma/-/blob/develop/Dockerfile
The buildpack file for heroku seems to say the same. Should we not try to run the same version they are running?
