From: "rapenne-s" <rapenne-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clamav: start freshclan after network-online target
Date: Sun, 16 Jan 2022 20:38:14 +0000
Message-ID: <155207.c1013948157@nixpkgs.nixlore.dev>
In-Reply-To: <155207@nixpkgs.nixlore.dev>
References: <155207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155207#issuecomment-1013948157
X-GitHub-Login: rapenne-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> looks like this would block clamd startup until `network-online.target` is reached. do the upstream units do this too?

indeed it does, but it's still an improvement over "it fails to start". I admit it would better if it would start independently of freshclam, and freshclam could try to restart every **frequency refresh**.
