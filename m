From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OpenAL gives wrong include and libs path with pkg-config
Date: Sat, 30 Apr 2022 12:38:42 +0000
Message-ID: <167528.c1113982124@nixpkgs.nixlore.dev>
In-Reply-To: <167528@nixpkgs.nixlore.dev>
References: <167528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167528#issuecomment-1113982124
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ideally, it would be fixed upstream. These are the offending lines (variables are absolute paths):

https://github.com/kcat/openal-soft/blob/22e6c0df6017aa86e2cd83d8073e4d490c55dd11/CMakeLists.txt#L1256-L1258
