From: "huantianad" <huantianad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unityhub: update dependency openssl_1_1 -> openssl_3
Date: Thu, 18 May 2023 19:20:34 +0000
Message-ID: <231547.c1553528193@nixpkgs.nixlore.dev>
In-Reply-To: <231547@nixpkgs.nixlore.dev>
References: <231547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231547#issuecomment-1553528193
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah unfortunately there's not much we can do about older versions of the unity editor, thankfully newer version do support OpenSSL3.

Another workaround is overriding `extraLibs`, adding `openssl_1_1` to it yourself, if you don't want to pin Unity Hub to an older version.
