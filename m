From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vulkan-loader: fix pkg-config include directory
Date: Mon, 01 Feb 2021 20:01:56 +0000
Message-ID: <108890.c771120291@nixpkgs.nixlore.dev>
In-Reply-To: <108890@nixpkgs.nixlore.dev>
References: <108890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108890#issuecomment-771120291
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, the `CMAKE_INSTALL_INCLUDEDIR` is supposed to change the path of the `includedir` in the pkgconfig file. And it does that for me on master (3c88f38a5da441628ef3b4c018d05ccd255a1e58).
