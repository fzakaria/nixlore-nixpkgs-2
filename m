From: "carlosdagos" <carlosdagos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cntlm: does not work properly compared to Ubuntu
Date: Mon, 24 Mar 2025 10:13:33 +0000
Message-ID: <146097.c2747581478@nixpkgs.nixlore.dev>
In-Reply-To: <146097@nixpkgs.nixlore.dev>
References: <146097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146097#issuecomment-2747581478
X-GitHub-Login: carlosdagos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing this as I don't think it's an issue with the package, as @henriqueqc points out it may be the hostname setting affecting the NTLM server. And this would make sense, as some servers may verify the hostname against the username (assuming corporate environments). We can reopen if necessary, but I don't think on the package side there's much to do here :)
