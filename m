From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] houdini: 18.0 -> 18.5
Date: Mon, 30 Aug 2021 23:40:36 +0000
Message-ID: <131349.c908780933@nixpkgs.nixlore.dev>
In-Reply-To: <131349@nixpkgs.nixlore.dev>
References: <131349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131349#issuecomment-908780933
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this PR broke the evaluation https://github.com/NixOS/nixpkgs/runs/3467340116, `libudev` is not defined. 
Fixed on https://github.com/NixOS/nixpkgs/pull/136246
