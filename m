From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flatbuffers: 2.0.0 -> 2.0.6
Date: Fri, 05 Aug 2022 21:49:56 +0000
Message-ID: <182917.c1206923172@nixpkgs.nixlore.dev>
In-Reply-To: <182917@nixpkgs.nixlore.dev>
References: <182917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182917#issuecomment-1206923172
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before suggesting a revert please always check upstream for fixes. Those commits seem to fix the compatibility with flatbuffers. 

https://github.com/tensorflow/tensorflow/commit/bf0901b663e87f081c7a317fe1ac705ab1a2df8b
https://github.com/tensorflow/tensorflow/commit/625a4045bc0728c0f3d1b63e05749201f8b401dd

But I assume this was broken since the flatbuffers 2.0.0 update and the patches are quite big. Tensorflow 2.10.0 seems to be released soonish. If that takes to long I would suggest to bring back flatbuffers_1 instead of doing a revert. 

Collecting this information took me no more than 5 minutes and something reasonable to expect from a maintainer.
