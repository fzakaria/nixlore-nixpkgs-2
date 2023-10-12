From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redpanda: mark broken
Date: Thu, 12 Oct 2023 18:48:22 +0000
Message-ID: <253549.c1760194406@nixpkgs.nixlore.dev>
In-Reply-To: <253549@nixpkgs.nixlore.dev>
References: <253549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253549#issuecomment-1760194406
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

redpanda server should also be marked as broken.
redpanda contains just a simple client to interact with a redpanda server, the package should probably be renamed. I'm going to rename this package and remove the broken label and mark the server as broken.
Thank you for reporting!
