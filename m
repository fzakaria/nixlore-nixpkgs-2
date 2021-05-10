From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Slim libc on all platforms
Date: Mon, 10 May 2021 15:03:06 +0000
Message-ID: <122416.c836809968@nixpkgs.nixlore.dev>
In-Reply-To: <122416@nixpkgs.nixlore.dev>
References: <122416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122416#issuecomment-836809968
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GNU libiconv does comes separately. As long as the rest of glibc doesn't depend on libiconv making a circular dep it should be possible. I don't know whether there is such a circular dep.
