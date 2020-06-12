From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postfix: Replaced config key by recommendation and introduced usage of system trust store
Date: Fri, 12 Jun 2020 11:14:31 +0000
Message-ID: <90115.r429656305@nixpkgs.nixlore.dev>
In-Reply-To: <90115@nixpkgs.nixlore.dev>
References: <90115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90115#pullrequestreview-429656305
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

If I understand  correctly, the client certificate was no longer requested by our smtpd postfix configuration and this is why you remove the `smtpd_tls_CAfile` option. Is it correct?
