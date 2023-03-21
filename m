From: "davisrichard437" <davisrichard437@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gscreenshot: init at 3.4.0
Date: Tue, 21 Mar 2023 14:47:56 +0000
Message-ID: <221692.c1477974490@nixpkgs.nixlore.dev>
In-Reply-To: <221692@nixpkgs.nixlore.dev>
References: <221692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221692#issuecomment-1477974490
X-GitHub-Login: davisrichard437
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have just adjusted the package to provide both X11 and Wayland support by default, providing `x11Support` and `waylandSupport` flags as arguments that I might hope a potential user might be able to override if they only want one or the other. Is this appropriate?
