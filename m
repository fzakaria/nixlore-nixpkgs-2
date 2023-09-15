From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.onnx: switch to protobuf 4.x
Date: Fri, 15 Sep 2023 10:06:13 +0000
Message-ID: <255077.c1721016501@nixpkgs.nixlore.dev>
In-Reply-To: <255077@nixpkgs.nixlore.dev>
References: <255077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255077#issuecomment-1721016501
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@acairncross thanks a lot for your idea, it worked flawlessly!
I went with c++ 14 since they suggested upstream that this is what they use and recommend.
I tested on x86_64-darwin and I'm going to start a nixpkgs-review on linux-x86_64.
I suggest we keep the substitute in place and check with the next version if it's still needed.
