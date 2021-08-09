From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: opensmtpd: missing makemap binary
Date: Mon, 09 Aug 2021 17:50:58 +0000
Message-ID: <100419.c895418703@nixpkgs.nixlore.dev>
In-Reply-To: <100419@nixpkgs.nixlore.dev>
References: <100419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100419#issuecomment-895418703
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, `smtpctl` inspects the name under which it was called to know whether it should behave as `smtpctl` or as `makemap`. `exec -a` is a way to lie to smtpctl, making it think it was called under the `makemap` name.
