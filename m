From: "IceCodeNew" <IceCodeNew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl: Support disabling deprecated functions
Date: Thu, 07 Jul 2022 16:03:50 +0000
Message-ID: <180452.c1177854388@nixpkgs.nixlore.dev>
In-Reply-To: <180452@nixpkgs.nixlore.dev>
References: <180452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180452#issuecomment-1177854388
X-GitHub-Login: IceCodeNew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> According to the docs this is a special developer only flag. Why do we need this in the openssl package?

I believe there is a circumstance that developers may fail to notice the API they are using is deprecated, and those who build that project against the OpenSSL disabled all the deprecated functions would be able to spot and report it.

Another reason is I prefer to streamline the functions that I do not need so as to speed up the compilation, and also reduce the attack surface. I do it all the time.
