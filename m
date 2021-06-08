From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.reason-native: init 2020-07-18-a33f152
Date: Tue, 08 Jun 2021 06:52:40 +0000
Message-ID: <125427.r678148726@nixpkgs.nixlore.dev>
In-Reply-To: <125427@nixpkgs.nixlore.dev>
References: <125427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125427#pullrequestreview-678148726
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Either add each package independently or gather them within a “scope” (defined using `newScope`).

Many of the `propagatedBuildInputs` are too generous (e.g., I think that `reason` should never be propagated).

IMO, things would be clearer if `shared` were a function (rather than plain old data).
