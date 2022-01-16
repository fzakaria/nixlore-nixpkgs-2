From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clamav: start freshclan after network-online target
Date: Sun, 16 Jan 2022 20:11:24 +0000
Message-ID: <155207.c1013943886@nixpkgs.nixlore.dev>
In-Reply-To: <155207@nixpkgs.nixlore.dev>
References: <155207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155207#issuecomment-1013943886
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looks like this would block clamd startup until `network-online.target` is reached. do the upstream units do this too?
