From: "acairncross" <acairncross@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.onnx: switch to protobuf 4.x
Date: Fri, 15 Sep 2023 13:16:11 +0000
Message-ID: <255077.c1721267065@nixpkgs.nixlore.dev>
In-Reply-To: <255077@nixpkgs.nixlore.dev>
References: <255077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255077#issuecomment-1721267065
X-GitHub-Login: acairncross
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know what the cause of the linker error is, but I have found by experimenting that setting `CMAKE_CXX_STANDARD 17` *and* removing the `cxxStandard` override for abseil makes the build succeed. I don't necessarily suggest that as a solution since I agree that C++ 14 should be sufficient.
