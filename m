From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ddclient: replace password with passwordFile option
Date: Sat, 06 Nov 2021 14:48:15 +0000
Message-ID: <143705.c962462266@nixpkgs.nixlore.dev>
In-Reply-To: <143705@nixpkgs.nixlore.dev>
References: <143705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143705#issuecomment-962462266
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@arcnmx I missed that! So this PR doesn't actually improve things... yet! Thanks for bringing this up.
@felschr can you please create a PR to utilize [LoadCredential](https://www.freedesktop.org/software/systemd/man/systemd.exec.html#Credentials) so the `passwordFile` can have secure permissions?
