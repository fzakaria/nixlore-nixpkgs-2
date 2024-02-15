From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alice-vision: init at 3.0.0, add 3.1.0
Date: Thu, 15 Feb 2024 13:14:57 +0000
Message-ID: <256115.c1946075925@nixpkgs.nixlore.dev>
In-Reply-To: <256115@nixpkgs.nixlore.dev>
References: <256115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256115#issuecomment-1946075925
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Although I don't think it's great how the expression is effectively duplicated between the two versions.

Fully agree. When I started where https://github.com/NixOS/nixpkgs/pull/224262 left off, I wanted to keep the changes to `3.0.0` minimal considering that this was the code @hesiod initially agreed to maintain. A few months having passed without a reaction, I'm not even sure whether this is still the case. So I'll refactor as I think it will fit.

I still find it useful to have multiple versions since there seem to be 3D reconstruction pipelines that perform worse on newer versions (see https://github.com/alicevision/AliceVision/issues/1501).
