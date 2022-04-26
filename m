From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] proj: 8.2.1 -> 9.0.0
Date: Tue, 26 Apr 2022 02:58:04 +0000
Message-ID: <164879.r952678662@nixpkgs.nixlore.dev>
In-Reply-To: <164879@nixpkgs.nixlore.dev>
References: <164879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164879#pullrequestreview-952678662
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please add `-DNLOHMANN_JSON_ORIGIN=external` to `cmakeFlags` and `nlohmann_json` to `buildInputs`.
