From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: discussion about PIE and golang
Date: Sun, 22 Jan 2023 14:54:06 +0000
Message-ID: <211951.c1399511520@nixpkgs.nixlore.dev>
In-Reply-To: <211951@nixpkgs.nixlore.dev>
References: <211951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211951#issuecomment-1399511520
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For now I think we could just add `hardeningDisable = [ "pie" ]` to build-go-module (maybe add that to https://github.com/NixOS/nixpkgs/pull/211850?) and later look into properly enabling PIE when possible?
