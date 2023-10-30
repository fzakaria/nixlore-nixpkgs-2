From: "elohmeier" <elohmeier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ollama: 0.0.17 -> 0.1.7
Date: Mon, 30 Oct 2023 05:53:13 +0000
Message-ID: <257760.c1784527849@nixpkgs.nixlore.dev>
In-Reply-To: <257760@nixpkgs.nixlore.dev>
References: <257760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257760#issuecomment-1784527849
X-GitHub-Login: elohmeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for testing, I had updated llama-cpp which introduced a regression how the completion endpoint works. I've now updated both llama-cpp and ollama to their latest versions and patched the issue within ollama.
