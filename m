From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] betterbird: init at 102.8.0-bb30
Date: Thu, 23 Mar 2023 14:33:56 +0000
Message-ID: <217930.r1354769615@nixpkgs.nixlore.dev>
In-Reply-To: <217930@nixpkgs.nixlore.dev>
References: <217930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217930#pullrequestreview-1354769615
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

We consider the betterbird package similar to librewolf, and would like to enforce the same boundaries. This means that betterbird cannot live alongside thunderbird in the thunderbird package directory, where due to the required patching it has essentially taken over most of the LoC.

Personally I'm wary about unnecessary changes to `buildMozillaMach` and I would very much like to keep them to a minimum.
