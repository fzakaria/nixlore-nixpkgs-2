From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] musescore: 3.6.2 -> 4.0.1
Date: Tue, 20 Dec 2022 23:37:55 +0000
Message-ID: <206559.r1225278302@nixpkgs.nixlore.dev>
In-Reply-To: <206559@nixpkgs.nixlore.dev>
References: <206559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206559#pullrequestreview-1225278302
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The license has been changed to GPL3 in this version. See https://github.com/musescore/MuseScore/blob/master/LICENSE.GPL

With the big change, I wonder if people will want to keep the old version. With the massive rewrite, should the v3 go into `v3.nix` and the `default.nix` start with v4? (although upstream wanted to stay compatible as much as possible, so maybe not?)
