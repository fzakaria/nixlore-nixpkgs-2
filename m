From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk4: init at 4.0.2
Date: Thu, 21 Jan 2021 23:45:18 +0000
Message-ID: <107405.c765012979@nixpkgs.nixlore.dev>
In-Reply-To: <107405@nixpkgs.nixlore.dev>
References: <107405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107405#issuecomment-765012979
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does it make sense to add `vulkan-loader` to `propagatedNativeBuildInputs` so downstream dependencies can locate vulkan via pkg-config?
