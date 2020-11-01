From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jsoncpp: 1.9.2 -> 1.9.4
Date: Sun, 01 Nov 2020 20:45:49 +0000
Message-ID: <102379.r521259501@nixpkgs.nixlore.dev>
In-Reply-To: <102379@nixpkgs.nixlore.dev>
References: <102379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102379#pullrequestreview-521259501
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good, can confirm the ppc64le issue is now fixed. WFM on darwin and non-nixos linux. Might want to reduce closure size with `outputs = [ "out" "dev" ]` and `"-DBUILD_OBJECT_LIBS=OFF"`

Reviewed-by: r-burns <r-burns@users.noreply.github.com>
