From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/setup.sh: make sure $sourceRoot has +x before cd-ing
Date: Thu, 24 Mar 2022 04:11:37 +0000
Message-ID: <117357.c1077048779@nixpkgs.nixlore.dev>
In-Reply-To: <117357@nixpkgs.nixlore.dev>
References: <117357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117357#issuecomment-1077048779
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is fine with me. I am not worried about `unpackPhase` becoming more complex, as I would like Nixpkgs to eventually make `unpackPhase` opt-in as more packages support out-of-tree builds.
