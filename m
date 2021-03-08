From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grpc: 1.35.0 -> 1.36.1
Date: Mon, 08 Mar 2021 13:31:27 +0000
Message-ID: <114611.c792757990@nixpkgs.nixlore.dev>
In-Reply-To: <114611@nixpkgs.nixlore.dev>
References: <114611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114611#issuecomment-792757990
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@andersk I dropped the abseil-cpp changes.

IIUC we should build abseil with 

    [ "-DCMAKE_CXX_STANDARD=17" "-DBUILD_SHARED_LIBS=ON" ]

and offer a static variant for or-tools. I'm going to change it in another PR.
