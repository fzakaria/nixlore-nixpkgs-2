From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `ENOTCACHED` error on bumped `homepage-dashboard` NPM package
Date: Wed, 02 Aug 2023 16:24:56 +0000
Message-ID: <246586.c1662534769@nixpkgs.nixlore.dev>
In-Reply-To: <246586@nixpkgs.nixlore.dev>
References: <246586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/246586#issuecomment-1662534769
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream has not updated [`package-lock.json`](https://github.com/benphelps/homepage/blob/main/package-lock.json) but keeps updating `package.json`. Probably they are only using [`pnpm-lock.yaml`](https://github.com/benphelps/homepage/blob/main/pnpm-lock.yaml) now but you could ask upstream to keep `package-lock.json` up to date.
