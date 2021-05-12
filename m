From: "mogorman" <mogorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ErlangR24: init at 24.0
Date: Wed, 12 May 2021 16:42:25 +0000
Message-ID: <122723.c839930871@nixpkgs.nixlore.dev>
In-Reply-To: <122723@nixpkgs.nixlore.dev>
References: <122723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122723#issuecomment-839930871
X-GitHub-Login: mogorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

on my box I applied the config change they sugggested
`    configureFlags = [ "--disable-parallel-configure" ];`
but it seems to not be able to find ssl regardless
`configure: WARNING: No (usable) OpenSSL found, skipping ssl, ssh and crypto applications`
