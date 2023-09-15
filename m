From: "Followin" <Followin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] jetbrains-rust-rover: init at 232.9921.46(EAP)
Date: Fri, 15 Sep 2023 20:25:33 +0000
Message-ID: <255283.c1721827179@nixpkgs.nixlore.dev>
In-Reply-To: <255283@nixpkgs.nixlore.dev>
References: <255283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255283#issuecomment-1721827179
X-GitHub-Login: Followin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yup, found the way to run the required tests and changed patching of the whole plugins folder to patching the linker of required rust plugin shipped with the RustRover. It works and tests pass but I'm not sure it's the way to go about it though...
