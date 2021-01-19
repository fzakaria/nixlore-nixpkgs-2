From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-pam: remove broken musl pam_exec patch
Date: Tue, 19 Jan 2021 14:07:05 +0000
Message-ID: <109906.c762861029@nixpkgs.nixlore.dev>
In-Reply-To: <109906@nixpkgs.nixlore.dev>
References: <109906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109906#issuecomment-762861029
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> and has been broken in this configuration since, as the removed
> patch does not apply cleanly.

That is because of

>  patches = lib.optionals (stdenv.hostPlatform.libc == "musl") [

I think adding linux-pam-musl would avoid this in the future.
