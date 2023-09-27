From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] graalvm-ce: 22.3.1 -> 21.0.0
Date: Wed, 27 Sep 2023 21:57:21 +0000
Message-ID: <257433.c1738131910@nixpkgs.nixlore.dev>
In-Reply-To: <257433@nixpkgs.nixlore.dev>
References: <257433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257433#issuecomment-1738131910
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build babashka babashka-unwrapped bbin clj-kondo clojure-lsp dapl-native dbqn-native graalvm-ce graalvmCEPackages.graaljs graalvmCEPackages.graalnodejs graalvmCEPackages.graalpy graalvmCEPackages.truffleruby jet neil vscode-extensions.betterthantomorrow.calva zprint

Finally fix the remaining issues in macOS thanks to the help of @reckenrode. This PR should be ready for review/merge now.
