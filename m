From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tengine: Add modules to passthru
Date: Wed, 14 Apr 2021 14:47:21 +0000
Message-ID: <119427.c819576202@nixpkgs.nixlore.dev>
In-Reply-To: <119427@nixpkgs.nixlore.dev>
References: <119427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119427#issuecomment-819576202
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, it seems to work fine when I add the `brotli` module to `additionalModules` in `nginx-variants` - all the variants build fine and pass the test. 2d3200e010cc4c6fae62d9f6c31357cb97d606d4 is now reverted. I also added all the nginx tests to `nginx`s `passthru.tests` to make it easier to run all tests in one go.
