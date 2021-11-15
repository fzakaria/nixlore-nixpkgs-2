From: "smaret" <smaret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: R is broken on darwin
Date: Mon, 15 Nov 2021 14:43:42 +0000
Message-ID: <146131.c968979366@nixpkgs.nixlore.dev>
In-Reply-To: <146131@nixpkgs.nixlore.dev>
References: <146131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146131#issuecomment-968979366
X-GitHub-Login: smaret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is a full log of the test that fails on `x86_darwin`: 
https://gist.github.com/smaret/a84767c9bb45445e0066d98c3967f9dc
It seems that the test tries to connect to a window server and fails (as expected). We should probably just skip that test.
