From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] searxng: init at 2022-02-25
Date: Sat, 26 Feb 2022 18:53:26 +0000
Message-ID: <161867.c1052454966@nixpkgs.nixlore.dev>
In-Reply-To: <161867@nixpkgs.nixlore.dev>
References: <161867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161867#issuecomment-1052454966
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ERROR:searx.webapp: server.secret_key is not changed. Please use something else instead of ultrasecretkey.

Did you set `SEARX_SECRET_KEY` (or `settings.server.secret_key`)?
