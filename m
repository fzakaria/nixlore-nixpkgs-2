From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/matrix-synapse: update docs
Date: Fri, 24 Jun 2022 14:14:17 +0000
Message-ID: <178858.c1165618354@nixpkgs.nixlore.dev>
In-Reply-To: <178858@nixpkgs.nixlore.dev>
References: <178858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178858#issuecomment-1165618354
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do note that upstream recommends running everything through a reverse proxy https://matrix-org.github.io/synapse/latest/reverse_proxy.html with something like nginx doing the SSL-termination for both federation and client
