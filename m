From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: session support can be disabled if needed
Date: Tue, 11 Apr 2023 15:59:00 +0000
Message-ID: <225709.c1503671848@nixpkgs.nixlore.dev>
In-Reply-To: <225709@nixpkgs.nixlore.dev>
References: <225709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225709#issuecomment-1503671848
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not sure this warrants introducing another flag when one can just use `php.overrideAttrs (attrs: { configureFlags = attrs.configureFlags ++ ["--disable-session"]; })`. Unless there are other use cases.
