From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grpc: fix build input propagation
Date: Mon, 15 Mar 2021 21:01:35 +0000
Message-ID: <116317.c799749512@nixpkgs.nixlore.dev>
In-Reply-To: <116317@nixpkgs.nixlore.dev>
References: <116317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116317#issuecomment-799749512
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gRPC generated code requires those libraries in addition to libgrpc itself. Propagating them makes it so every package that depends on gRPC also gets those libraries in its environment.
