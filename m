From: "louwers" <louwers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PM2 not a startup process
Date: Sat, 05 Aug 2023 10:13:04 +0000
Message-ID: <246807.c1666462044@nixpkgs.nixlore.dev>
In-Reply-To: <246807@nixpkgs.nixlore.dev>
References: <246807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/246807#issuecomment-1666462044
X-GitHub-Login: louwers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you mean a configuration option? Yes that is possible, but that should be considered a feature request.

The implementation of that option won't run `pm2 startup`. NixOS is not listed as one of the supported distributions: https://pm2.keymetrics.io/docs/usage/startup/ This makes sense because this would need to be declaratively configured in the case of NixOS.
