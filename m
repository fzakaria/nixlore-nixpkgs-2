From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cryptpad: allow config with attrset
Date: Sat, 13 Feb 2021 07:52:40 +0000
Message-ID: <89384.c778579316@nixpkgs.nixlore.dev>
In-Reply-To: <89384@nixpkgs.nixlore.dev>
References: <89384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89384#issuecomment-778579316
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How about making `settings` nullable rather than `configFile`, and use `settings` if it is not null.
