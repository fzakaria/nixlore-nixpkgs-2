From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.wordcloud: 1.6.0 -> 1.8.1
Date: Wed, 30 Dec 2020 05:50:36 +0000
Message-ID: <107906.r559775163@nixpkgs.nixlore.dev>
In-Reply-To: <107906@nixpkgs.nixlore.dev>
References: <107906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107906#pullrequestreview-559775163
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

buildPythonPackage's `checkInputs` maps to mkDerivation's `installCheckInputs`
