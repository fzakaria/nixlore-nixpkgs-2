From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot build conferer from github
Date: Mon, 22 Mar 2021 23:10:34 +0000
Message-ID: <116456.c804455171@nixpkgs.nixlore.dev>
In-Reply-To: <116456@nixpkgs.nixlore.dev>
References: <116456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116456#issuecomment-804455171
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a workaround, try `callCabal2NixWithOptions name path "--no-hpack" {}`.
