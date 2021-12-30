From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/openrgb: init module
Date: Thu, 30 Dec 2021 23:47:18 +0000
Message-ID: <152791.c1003214674@nixpkgs.nixlore.dev>
In-Reply-To: <152791@nixpkgs.nixlore.dev>
References: <152791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152791#issuecomment-1003214674
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could we also make an option for the service to load a profile on startup? maybe even generate a profile and apply it?

Looks like it uses some binary encoding for the profiles, so generating a configuration is probably out of the question. But I could probably have it where a profile can be referenced.
