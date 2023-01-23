From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rapidjson: disable checks when cross-compiling
Date: Mon, 23 Jan 2023 02:54:34 +0000
Message-ID: <212200.c1399723091@nixpkgs.nixlore.dev>
In-Reply-To: <212200@nixpkgs.nixlore.dev>
References: <212200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212200#issuecomment-1399723091
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding it to buildInputs do work, I suppose the reson is that rapidjson is building the tests in build phase.
