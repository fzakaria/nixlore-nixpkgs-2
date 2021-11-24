From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mod_itk: init at 2.4.7-04
Date: Wed, 24 Nov 2021 13:14:55 +0000
Message-ID: <147015.c977867413@nixpkgs.nixlore.dev>
In-Reply-To: <147015@nixpkgs.nixlore.dev>
References: <147015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147015#issuecomment-977867413
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@karantan would it be better to add another entry to [services.httpd.mpm](https://github.com/NixOS/nixpkgs/blob/263ef4cc4146c9fab808085487438c625d4426a9/nixos/modules/services/web-servers/apache-httpd/default.nix#L584) and then update the module accordingly?
