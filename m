From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GLMakie.jl and GLFW.jl fails to run due to missing libs (Julia)
Date: Fri, 29 Jul 2022 23:19:25 +0000
Message-ID: <182583.c1200027885@nixpkgs.nixlore.dev>
In-Reply-To: <182583@nixpkgs.nixlore.dev>
References: <182583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182583#issuecomment-1200027885
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I solve this with `nix-ld` and a Julia wrapper script. 
See https://github.com/wentasah/nix-conf/blob/34ffe8c9d550a112edfe1984ae6a50405c9286cf/pkgs/julia-wrapper/default.nix
and https://github.com/wentasah/nix-conf/blob/34ffe8c9d550a112edfe1984ae6a50405c9286cf/steelpick/configuration.nix#L192.
You would need to add OpenGL libraries to the list of libraries in the wrapper script.
