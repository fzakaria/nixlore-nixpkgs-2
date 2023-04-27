From: "oluceps" <oluceps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `programs.neovim.configure.customRC` doesn't work in 22.11
Date: Thu, 27 Apr 2023 05:53:38 +0000
Message-ID: <228450.c1524764987@nixpkgs.nixlore.dev>
In-Reply-To: <228450@nixpkgs.nixlore.dev>
References: <228450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228450#issuecomment-1524764987
X-GitHub-Login: oluceps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue has been resolved off-platform. Caused by adding an unnecessary `environment.systemPackages = [neovim];`
