From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cmake: 3.18.4 -> 3.19.0
Date: Tue, 24 Nov 2020 18:38:36 +0000
Message-ID: <104637.r537802100@nixpkgs.nixlore.dev>
In-Reply-To: <104637@nixpkgs.nixlore.dev>
References: <104637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104637#pullrequestreview-537802100
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

causes `CMake Error: install(EXPORT "aws-c-common-targets" ...) includes target "aws-c-common" more than once in the export set.`

related post: https://stackoverflow.com/questions/64507009/aws-cpp-sdk-fails-during-windows-build-due-to-installexport-foo-targets
