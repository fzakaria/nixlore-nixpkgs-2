From: "kvark" <kvark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fuzzfetch: init at 2.0.0
Date: Tue, 21 Dec 2021 21:48:26 +0000
Message-ID: <151590.c999115725@nixpkgs.nixlore.dev>
In-Reply-To: <151590@nixpkgs.nixlore.dev>
References: <151590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151590#issuecomment-999115725
X-GitHub-Login: kvark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR is in a good shape, but I'm not too confident about how useful it is. This tool downloads binaries. Running those binaries requires a lot of ELF patching. Should this patching be a part of the package here somehow? Or maybe at least some script included that knows all of the rpaths to patch the binaries?
