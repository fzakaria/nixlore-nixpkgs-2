From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/wireplumber: start wireplumber after xdg-deskop-portal if enabled
Date: Thu, 20 Apr 2023 13:25:32 +0000
Message-ID: <227257.c1516327218@nixpkgs.nixlore.dev>
In-Reply-To: <227257@nixpkgs.nixlore.dev>
References: <227257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227257#issuecomment-1516327218
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The change itself seems OK, but I don't really see why we should add another serialization point to the startup process just to avoid one racy log message.
