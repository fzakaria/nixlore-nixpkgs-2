From: "tysonzero" <tysonzero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHCJS removed?
Date: Wed, 11 May 2022 07:50:55 +0000
Message-ID: <130584.c1123307840@nixpkgs.nixlore.dev>
In-Reply-To: <130584@nixpkgs.nixlore.dev>
References: <130584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130584#issuecomment-1123307840
X-GitHub-Login: tysonzero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti I don't suppose you know approximately what nixpkgs commits were the latest with a working ghcjs-8.6? Due to a TH bug and a huge performance regression we can't use ghcjs-8.10, and are currently on [this commit](https://github.com/NixOS/nixpkgs/tree/4dd5c93998da55002fdec1c715c680531420381c) from 3 years ago. Unfortunately that nixpkgs has some bugs to do with mistakenly thinking some SSL certificates are expired, so I was hoping to upgrade a little whilst still continuing to use ghcjs-8.6.
