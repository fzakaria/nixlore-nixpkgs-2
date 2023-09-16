From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.onnx: switch to protobuf 4.x
Date: Sat, 16 Sep 2023 08:44:59 +0000
Message-ID: <255077.c1722179256@nixpkgs.nixlore.dev>
In-Reply-To: <255077@nixpkgs.nixlore.dev>
References: <255077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255077#issuecomment-1722179256
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@andersk sorry to bring you into this, (feel free to ignore if you don't have time).
Given the problems we have, I found this option for abseil https://github.com/abseil/abseil-cpp/blob/master/CMakeLists.txt#L73C8-L73C30
I thought I would give a go at enabling it to see if we still get an error on building onnx.
I'm shooting from the hip here.
If you have any ideas, I'm happy to try other things.
