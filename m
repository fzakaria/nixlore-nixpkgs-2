From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencl-headers: 2020.06.16 -> 2021.06.30
Date: Mon, 08 Nov 2021 00:44:36 +0000
Message-ID: <134228.c962718084@nixpkgs.nixlore.dev>
In-Reply-To: <134228@nixpkgs.nixlore.dev>
References: <134228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134228#issuecomment-962718084
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, the only regression I see on x86_64-darwin is python3.pkgs.sasmodels, but I think that's due to something wrong with my testing platform because I can't build it on master either and hydra builds it fine.
