From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/k3s: Add environmentFile as an option for configuring
Date: Wed, 22 Feb 2023 11:39:09 +0000
Message-ID: <214834.r1309060082@nixpkgs.nixlore.dev>
In-Reply-To: <214834@nixpkgs.nixlore.dev>
References: <214834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214834#pullrequestreview-1309060082
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The patch looks good except for a small typo (see below).

However, the options already include `tokenFile`. That's been the only secret I needed to deploy a k3s cluster. What's the use case you have in mind? I mean... what more secrets would you need?
