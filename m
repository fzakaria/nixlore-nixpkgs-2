From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libosmpbf: 1.3.3 -> 1.5.0
Date: Wed, 03 Mar 2021 15:14:47 +0000
Message-ID: <110067.c789787357@nixpkgs.nixlore.dev>
In-Reply-To: <110067@nixpkgs.nixlore.dev>
References: <110067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110067#issuecomment-789787357
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

note for future efforts: 
- went partly down the path of trying to use cmake
- ran into issues with protobuf-module.cmake and some other cmake include's being needed. 
- Seems like bloaty and onnxruntime.dev have these modules. in `/lib/cmake/protobuf`
