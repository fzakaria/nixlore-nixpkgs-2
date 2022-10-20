From: "wnklmnn" <wnklmnn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jugglinglab: 1.2.1 -> 1.6.3
Date: Thu, 20 Oct 2022 21:00:11 +0000
Message-ID: <196457.c1286144316@nixpkgs.nixlore.dev>
In-Reply-To: <196457@nixpkgs.nixlore.dev>
References: <196457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196457#issuecomment-1286144316
X-GitHub-Login: wnklmnn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for your PR :) 

To get around the `NoClassDefFoundError` you need to add the full- path of the jar file to the classpath.

Right now you've added `commons-math3-3.6.1.jar` to the classpath. Since you already copy the jar files to `$out/lib` you can just prefix the other jars with `$out/lib`.
