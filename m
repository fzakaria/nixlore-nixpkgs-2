From: "shadowrylander" <shadowrylander@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kata-containers: init at 1.11.2
Date: Wed, 06 Jan 2021 08:58:06 +0000
Message-ID: <93526.c755173230@nixpkgs.nixlore.dev>
In-Reply-To: <93526@nixpkgs.nixlore.dev>
References: <93526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93526#issuecomment-755173230
X-GitHub-Login: shadowrylander
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just realized something: would you not also have to add `kata` to the allowed backends in the `virtualisation.oci-containers.backend` module option? If not, how do we use this package?
