From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bug - RaySession fails to start
Date: Fri, 05 May 2023 23:12:30 +0000
Message-ID: <228223.c1536888704@nixpkgs.nixlore.dev>
In-Reply-To: <228223@nixpkgs.nixlore.dev>
References: <228223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228223#issuecomment-1536888704
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it needs ``libxcb``.
You might also have to add that and maybe other qt stuff to the wrapper.
