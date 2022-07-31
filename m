From: "truh" <truh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plantuml-server: 1.2022.2 -> 1.2022.6
Date: Sun, 31 Jul 2022 10:45:18 +0000
Message-ID: <183731.r1056548624@nixpkgs.nixlore.dev>
In-Reply-To: <183731@nixpkgs.nixlore.dev>
References: <183731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183731#pullrequestreview-1056548624
X-GitHub-Login: truh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Works for me.

Tested 
* build on MacOS

* Start on MacOS with Jetty

  ```
  nix-build -A plantuml-server -A jetty .
  java -jar result-2/start.jar --module=deploy,http,jsp jetty.home=result-2/ jetty.base=result/
  ```

Reviewed-by: truh <truh@users.noreply.github.com>
