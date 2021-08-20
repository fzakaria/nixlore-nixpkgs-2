From: "erdnaxe" <erdnaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/grafana: systemd unit hardening
Date: Fri, 20 Aug 2021 12:13:38 +0000
Message-ID: <134174.c902648803@nixpkgs.nixlore.dev>
In-Reply-To: <134174@nixpkgs.nixlore.dev>
References: <134174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134174#issuecomment-902648803
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We have had an issue where [sandboxing broke e-mail support](https://github.com/NixOS/nixpkgs/issues/103446) before. This still hasn't been resolved, so it would be great to avoid another issue. I think you are heading down the right path with that option... but who can we call to test this? thinking

According to https://grafana.com/docs/grafana/latest/alerting/old-alerting/notifications/#email Grafana is speaking to a SMTP server rather than calling `sendmail` directly, so it might still be able to send e-mails.
