From: "ditsuke" <ditsuke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] modern-cpp-kafka: init at 2023.03.07
Date: Mon, 28 Aug 2023 09:46:33 +0000
Message-ID: <251825.rc1307202869@nixpkgs.nixlore.dev>
In-Reply-To: <251825.rc1306715684@nixpkgs.nixlore.dev>
References: <251825@nixpkgs.nixlore.dev> <251825.rc1306715684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251825#discussion_r1307202869
X-GitHub-Login: ditsuke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/modern-cpp-kafka/default.nix b/pkgs/development/libraries/modern-cpp-kafka/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +
> +  buildInputs = [ boost ];
> +  propagatedBuildInputs = [ rdkafka ];
> +  testInputs = [ gtest rapidjson ];
> +  nativeBuildInputs = [ cmake ];
> +
> +  buildPhase = ''
> +    cmake .

Just the headers
