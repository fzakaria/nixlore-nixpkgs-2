From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vulkan-loader: fix pkg-config include directory
Date: Fri, 22 Jan 2021 11:31:52 +0000
Message-ID: <108890.c765338792@nixpkgs.nixlore.dev>
In-Reply-To: <108890@nixpkgs.nixlore.dev>
References: <108890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108890#issuecomment-765338792
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I updated the PR to not use the output "hack" anymore, but simply set `CMAKE_INSTALL_INCLUDEDIR`.

I also included a simple `installCheckPhase` to ensure the `vulkan-headers` include directory is actuall present in the `vulkan.pc` file.
