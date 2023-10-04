From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] imhex: 1.30.1 -> unstable-2023-10-01
Date: Wed, 04 Oct 2023 09:08:22 +0000
Message-ID: <258964.c1746455943@nixpkgs.nixlore.dev>
In-Reply-To: <258964@nixpkgs.nixlore.dev>
References: <258964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258964#issuecomment-1746455943
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like this relies on capstone >=5 

https://github.com/WerWolv/ImHex/blob/a62ede784018f9d5aaf40587f71a1271429ab50b/lib/libimhex/include/hex/helpers/disassembler.hpp#L30

https://github.com/capstone-engine/capstone/blob/1fc1011d669c893ecd7cb107d3a8e4976ff10e19/include/capstone/capstone.h#L51
