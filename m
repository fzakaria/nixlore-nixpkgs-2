From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grpc: fix build input propagation
Date: Mon, 15 Mar 2021 22:59:52 +0000
Message-ID: <116317.c799810533@nixpkgs.nixlore.dev>
In-Reply-To: <116317@nixpkgs.nixlore.dev>
References: <116317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116317#issuecomment-799810533
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should be done now. I shortly tried to use the nixpkgs provided abseil-cpp but I had no success (I'm really bad at build systems). But it may also have something to do with that abseil-cpp doesn't have a pkg-config file yet (https://github.com/abseil/abseil-cpp/commit/eb317a701b83bf9a4f2a035d75747a3d76a48324 seems to add that). So I would like to keep that out for now as it also is correct to do it the current way (bundle abseil)
