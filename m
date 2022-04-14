From: "lorenz" <lorenz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update and fix Linphone
Date: Thu, 14 Apr 2022 13:20:31 +0000
Message-ID: <157178.c1099179664@nixpkgs.nixlore.dev>
In-Reply-To: <157178@nixpkgs.nixlore.dev>
References: <157178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157178#issuecomment-1099179664
X-GitHub-Login: lorenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the explanation. Having only `decaf` to go on finding the actual upstream of that library is hard because they call their project and repo `Ed448-Goldilocks`, not decaf. Also the OpenSSL dependency is there (when calling ldd on the desktop version) but is not directly depended on by Linphone but by a transitive dependency of it (probably QT). If you aren't already depending on OpenSSL, using a smaller cryptography implementation is fine. So consider my concerns resolved.
