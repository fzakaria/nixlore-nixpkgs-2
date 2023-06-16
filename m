From: "jdelStrother" <jdelStrother@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] manticoresearch: 5.0.3 -> 6.0.4
Date: Fri, 16 Jun 2023 11:16:15 +0000
Message-ID: <237929.c1594517263@nixpkgs.nixlore.dev>
In-Reply-To: <237929@nixpkgs.nixlore.dev>
References: <237929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237929#issuecomment-1594517263
X-GitHub-Login: jdelStrother
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fails under sandboxing because it tries to download http://github.com/nlohmann/json/archive/refs/tags/v3.10.5.zip

Depending on how manticore have set up their make files, you might be able to fix it just by adding `nlohmann_json` into the buildInputs.
