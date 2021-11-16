From: "flurie" <flurie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cardpeek: fix build on darwin
Date: Tue, 16 Nov 2021 03:53:48 +0000
Message-ID: <146209.c969833653@nixpkgs.nixlore.dev>
In-Reply-To: <146209@nixpkgs.nixlore.dev>
References: <146209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146209#issuecomment-969833653
X-GitHub-Login: flurie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

oh hang on, we also needs to strip out the xcode test in the configure script before this will pass on hydra.
